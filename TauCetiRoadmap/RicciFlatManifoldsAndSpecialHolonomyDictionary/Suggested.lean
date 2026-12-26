module

import Mathlib.Analysis.Normed.Module.Alternating.Curry
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Topology.Algebra.Module.Alternating.Topology
import TauCeti.Analysis.Normed.Module.Alternating.Wedge.Specializations
import TauCeti.Topology.Algebra.Module.FiniteDimension

/-!
# Ricci-flat manifolds and special holonomy, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and with `sorry`, the headline theorems of the roadmap that are statable at the pins,
with the few definitions they need.

The headline theorems of the roadmap are the four statements of its Summary.

* **Linear G₂** (Layer 1, §§1.1–1.2): a G₂-form `φ = h* φ₀` on `ℝ⁷` determines exactly one
  inner product `g` and one orientation with `(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g(u, v) vol`, namely
  `g(u, v) = ⟨h u, h v⟩` and `vol = det(h) e¹²³⁴⁵⁶⁷`; the stabiliser `G₂` of the standard 3-form φ₀
  in `GL(7, ℝ)` lies in `SO(7)` (so that the metric and orientation do not depend on the choice of
  `h`: two matrices carrying a G₂-form to φ₀ differ by an element of `G₂ ⊆ SO(7)`), it is compact,
  its Lie algebra `{a : a · φ₀ = 0}` has dimension 14, and the `GL(7, ℝ)`-orbit of φ₀ is open.
  These are stated below.
* **Hypersymplectic structures** (Layer 7): not statable at the pins. The statement is about the
  metric `g_φ` of a G₂-structure on a seven-manifold as a smooth Riemannian metric, and about the
  Hodge star of that metric; the construction of `g_φ` from φ is a target of the README (§5.1),
  and the pinned Hodge star `TauCeti.SmoothForm.hodgeStar` takes the metric as given. The
  hypersymplectic triple also needs the definite triples of
  HyperkahlerAndQuaternionKahlerGeometryDictionary, which the pins do not have.
* **The matching condition** (Layer 8): not statable at the pins. It is about asymptotically
  cylindrical Calabi–Yau threefolds and hyperkähler K3 surfaces as Riemannian manifolds with
  triples of Kähler forms; the pins have algebraic K3 surfaces over a field and no hyperkähler
  K3 surface.
* **Riemann–Roch for irreducible holomorphic symplectic manifolds** (Layer 9): not statable at
  the pins. It needs the Todd classes of a compact complex manifold, the holomorphic Euler
  characteristic `χ(X, L)` of a holomorphic line bundle and the integral of top-degree cohomology
  classes, none of which the pins have.

The vector space ℝ⁷ is `Fin 7 → ℝ`, with the dual basis `e¹, …, e⁷` read as `e 0, …, e 6`.
-/

namespace TauCetiRoadmap.RicciFlatManifoldsAndSpecialHolonomyDictionary

open Matrix

/-! ## Layer 1: linear G₂-structures -/

/-- The elementary 3-form `eⁱ ∧ eʲ ∧ eᵏ` on `ℝ⁷`: its value on `(u, v, w)` is the determinant of
the `3 × 3` matrix of the `i`-th, `j`-th and `k`-th coordinates of `u`, `v`, `w`, so that
`e¹²³(e₁, e₂, e₃) = 1`. -/
noncomputable def elementaryThreeForm (i j k : Fin 7) : (Fin 7 → ℝ) [⋀^Fin 3]→ₗ[ℝ] ℝ :=
  Matrix.detRowAlternating.compLinearMap
    (LinearMap.pi ![LinearMap.proj i, LinearMap.proj j, LinearMap.proj k])

/-- The standard 3-form
`φ₀ = e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶` on `ℝ⁷` (Bryant, *Some remarks on
G₂-structures*, eq. (2.1)), as a continuous alternating map. -/
noncomputable def standardThreeForm : (Fin 7 → ℝ) [⋀^Fin 3]→L[ℝ] ℝ :=
  AlternatingMap.toContinuousAlternatingMap
    (elementaryThreeForm 0 1 2 + elementaryThreeForm 0 3 4 + elementaryThreeForm 0 5 6 +
      elementaryThreeForm 1 3 5 - elementaryThreeForm 1 4 6 - elementaryThreeForm 2 3 6 -
      elementaryThreeForm 2 4 5)

/-- The pullback `h* φ = φ(h ·, h ·, h ·)` of a 3-form on `ℝ⁷` by an invertible matrix `h`. -/
noncomputable def pullbackThreeForm (h : GL (Fin 7) ℝ) (φ : (Fin 7 → ℝ) [⋀^Fin 3]→L[ℝ] ℝ) :
    (Fin 7 → ℝ) [⋀^Fin 3]→L[ℝ] ℝ :=
  φ.compContinuousLinearMap
    (LinearMap.toContinuousLinearMap (Matrix.toLin' (h : Matrix (Fin 7) (Fin 7) ℝ)))

/-- **The metric and the orientation of a G₂-form** (README §1.1; Corti–Haskins–Nordström–Pacini,
eq. (2.3)). Let `φ = h* φ₀` for `h ∈ GL(7, ℝ)`. A `7 × 7` matrix `G` stands for the bilinear form
`(u, v) ↦ uᵀ G v` and a real number `c` for the 7-form `c e¹²³⁴⁵⁶⁷`; for `G` positive definite,
`c² = det G` says that this 7-form is a unit volume form of the inner product `G`, the sign of `c`
giving its orientation. Then `(ι_u φ ∧ ι_v φ ∧ φ)(e₁, …, e₇) = 6 (uᵀ G v) c` for all `u, v` exactly
when `G = hᵀ h` and `c = det h`: the G₂-form φ determines exactly one inner product
`g_φ(u, v) = ⟨h u, h v⟩` and one orientation, with volume form `vol_φ = det(h) e¹²³⁴⁵⁶⁷`, such that
`(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g_φ(u, v) vol_φ`. For `h = 1` they are the Euclidean metric and the
orientation `e¹²³⁴⁵⁶⁷`. Interior products are `curryLeft`, the wedge is Tau Ceti's, with the
determinant normalisation, and `Pi.single i 1` is the standard basis vector `e_(i+1)`. -/
theorem wedge_curryLeft_pullbackThreeForm_eq_iff (h : GL (Fin 7) ℝ)
    (φ : (Fin 7 → ℝ) [⋀^Fin 3]→L[ℝ] ℝ) (hφ : pullbackThreeForm h standardThreeForm = φ)
    (G : Matrix (Fin 7) (Fin 7) ℝ) (c : ℝ) (hc : c ^ 2 = G.det) :
    (∀ u v : Fin 7 → ℝ,
      ((φ.curryLeft u).wedge (φ.curryLeft v)).wedge φ (fun i : Fin 7 => Pi.single i 1) =
        6 * (u ⬝ᵥ (G *ᵥ v)) * c) ↔
      G = (h : Matrix (Fin 7) (Fin 7) ℝ)ᵀ * h ∧ c = (h : Matrix (Fin 7) (Fin 7) ℝ).det := by
  sorry

/-- The group `G₂ = {h ∈ GL(7, ℝ) : h* φ₀ = φ₀}`, the stabiliser of the standard 3-form (README
§1.2; Bryant, Definition 1). -/
noncomputable def g2 : Subgroup (GL (Fin 7) ℝ) where
  carrier := {h | pullbackThreeForm h standardThreeForm = standardThreeForm}
  one_mem' := by
    ext v
    simp [pullbackThreeForm]
  mul_mem' {a b} ha hb := by
    have ha' : pullbackThreeForm a standardThreeForm = standardThreeForm := ha
    have hb' : pullbackThreeForm b standardThreeForm = standardThreeForm := hb
    have key : pullbackThreeForm (a * b) standardThreeForm =
        pullbackThreeForm b (pullbackThreeForm a standardThreeForm) := by
      ext v
      simp [pullbackThreeForm, Function.comp_def, Matrix.mulVec_mulVec]
    change pullbackThreeForm (a * b) standardThreeForm = standardThreeForm
    rw [key, ha', hb']
  inv_mem' {a} ha := by
    have ha' : pullbackThreeForm a standardThreeForm = standardThreeForm := ha
    change pullbackThreeForm a⁻¹ standardThreeForm = standardThreeForm
    calc pullbackThreeForm a⁻¹ standardThreeForm
        = pullbackThreeForm a⁻¹ (pullbackThreeForm a standardThreeForm) := by rw [ha']
      _ = standardThreeForm := by
        ext v
        simp [pullbackThreeForm, Function.comp_def, Matrix.mulVec_mulVec]

/-- The infinitesimal stabiliser `{a ∈ 𝔤𝔩(7, ℝ) : a · φ₀ = 0}` of the standard 3-form, where
`(a · φ)(v₀, v₁, v₂) = φ(a v₀, v₁, v₂) + φ(v₀, a v₁, v₂) + φ(v₀, v₁, a v₂)`: the Lie algebra of
`G₂` (README §1.2; Bryant, Sections 2.4–2.5). -/
noncomputable def g2LieAlgebra : Submodule ℝ (Matrix (Fin 7) (Fin 7) ℝ) where
  carrier := {a | ∀ v : Fin 3 → Fin 7 → ℝ,
    ∑ i : Fin 3, standardThreeForm (Function.update v i (a *ᵥ v i)) = 0}
  zero_mem' v := by simp
  add_mem' {a b} ha hb v := by
    simp only [Matrix.add_mulVec] at ha hb ⊢
    simp only [ContinuousAlternatingMap.map_update_add, Finset.sum_add_distrib, ha v, hb v,
      add_zero]
  smul_mem' c a ha v := by
    simp only [Matrix.smul_mulVec] at ha ⊢
    simp only [ContinuousAlternatingMap.map_update_smul, ← Finset.smul_sum, ha v, smul_zero]

/-- A test of the definitions (README §1.2, second Check): `−Id` does not fix φ₀, since
`(−Id)* φ₀ = −φ₀` and `φ₀(e₁, e₂, e₃) = 1`. A definition of `G₂` as the stabiliser of the 4-form
ψ₀, or a zero 3-form in place of φ₀, would contain `−Id`. -/
example : (-1 : GL (Fin 7) ℝ) ∉ g2 := by
  intro h
  have hdet : ∀ v : Fin 3 → Fin 3 → ℝ, Matrix.detRowAlternating v = Matrix.det (Matrix.of v) :=
    fun _ => rfl
  have h' : pullbackThreeForm (-1) standardThreeForm = standardThreeForm := h
  have key := congrArg (fun φ => φ ![Pi.single 0 1, Pi.single 1 1, Pi.single 2 1]) h'
  simp [pullbackThreeForm, standardThreeForm, elementaryThreeForm, hdet, Matrix.det_fin_three,
    Function.comp_def] at key
  norm_num at key

/-- **G₂ lies in SO(7).** Every linear automorphism of `ℝ⁷` fixing φ₀ is orthogonal for the
Euclidean inner product and has determinant one, because it fixes the metric and the volume form
that φ₀ determines (README §§1.1–1.2; Corti–Haskins–Nordström–Pacini, Proposition 2.4). -/
theorem g2_le_specialOrthogonalGroup (h : GL (Fin 7) ℝ) (hh : h ∈ g2) :
    (h : Matrix (Fin 7) (Fin 7) ℝ) ∈ Matrix.specialOrthogonalGroup (Fin 7) ℝ := by
  sorry

/-- **G₂ is compact** (README §1.2): a closed subgroup of the compact group `SO(7)`. -/
theorem isCompact_g2 : IsCompact (g2 : Set (GL (Fin 7) ℝ)) := by
  sorry

/-- **The Lie algebra of G₂ lies in 𝔰𝔬(7)** (README §1.2): an infinitesimal stabiliser of φ₀
preserves the Euclidean metric that φ₀ determines, so it is skew-symmetric. -/
theorem g2LieAlgebra_le_skew (a : Matrix (Fin 7) (Fin 7) ℝ) (ha : a ∈ g2LieAlgebra) :
    aᵀ = -a := by
  sorry

/-- **G₂ has dimension 14** (README §1.2; Bryant, Sections 2.4–2.5): the Lie algebra
`{a : a · φ₀ = 0}` is the kernel of a surjection from `𝔰𝔬(7)` onto `ℝ⁷`, of dimension
`21 − 7 = 14`. -/
theorem finrank_g2LieAlgebra : Module.finrank ℝ g2LieAlgebra = 14 := by
  sorry

/-- **The open orbit** (README §1.2; Corti–Haskins–Nordström–Pacini, Proposition 2.4 (iv)): the
G₂-forms on `ℝ⁷`, the pullbacks `h* φ₀` of the standard 3-form by `h ∈ GL(7, ℝ)`, form an open set
of 3-forms. -/
theorem isOpen_range_pullbackThreeForm_standardThreeForm :
    IsOpen (Set.range fun h : GL (Fin 7) ℝ => pullbackThreeForm h standardThreeForm) := by
  sorry

end TauCetiRoadmap.RicciFlatManifoldsAndSpecialHolonomyDictionary
