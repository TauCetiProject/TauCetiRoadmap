import Mathlib

/-!
# Poisson geometry on singular spaces: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives suggested forms, against the
pinned Mathlib and Tau Ceti, for those targets of the roadmap that are statable at the pins, each
with `sorry`; it is not an exhaustive list of the roadmap's targets.

Stated below:

* the carrier `SikorskiSpace` of a differential space in the sense of Sikorski (Conventions 1,
  §1.1) and its smooth maps, with continuity of smooth maps;
* the Zariski cotangent space of the cone `ℝ²/ℤ₂` at its vertex is three-dimensional (§1.4 and the
  Worked examples), stated for the algebra of even smooth functions on `ℝ²`;
* Hilbert's finiteness theorem for a compact group acting linearly on `ℝⁿ` (§3.1);
* Schwarz's theorem on smooth invariants (§3.4).

The following headline theorems are not stated here. They need the subcartesian carrier, Zariski
tangent spaces of a general differential space, vector fields with their flows and orbits
(§§1.2–1.6), and the Poisson differential space structure of Layer 2, none of which is at the
pins; the reduced spaces of Layer 4 need, in addition, the orbit-type pieces of
HamiltonianReduction §R3.2.

* The symplectic leaves of a locally closed subcartesian Poisson differential space (§2.4) and the
  smoothness criterion (§2.5).
* The orbit space of a proper action as a locally closed subcartesian space (§3.5).
* Leaves of the singular reduced space are the strata, and its smooth points are the points of
  open strata (§§4.4, 4.6).
-/

noncomputable section

open scoped ContDiff Topology Matrix

namespace TauCetiRoadmap.SingularPoissonGeometry

/-! ## Layer 1: differential spaces -/

/-- A **differential structure in the sense of Sikorski** on a topological space `S` (Conventions 1;
Śniatycki, *Differential Geometry of Singular Spaces and Reduction of Symmetry*, Definition 2.1.1,
p. 15): a set of real functions whose initial topology is the topology of `S`, closed under
composition with smooth functions of finitely many variables, and local. -/
class SikorskiSpace (S : Type*) [t : TopologicalSpace S] where
  /-- The smooth functions `C∞(S)`. -/
  smooth : Set (S → ℝ)
  /-- The topology of `S` is the initial topology of the smooth functions. -/
  eq_iInf_induced : t = ⨅ f ∈ smooth, TopologicalSpace.induced f inferInstance
  /-- `F ∘ (f₁, …, fₙ)` is smooth for smooth `fᵢ` and smooth `F : ℝⁿ → ℝ`. -/
  comp_mem {n : ℕ} (f : Fin n → S → ℝ) (hf : ∀ i, f i ∈ smooth) (F : (Fin n → ℝ) → ℝ)
    (hF : ContDiff ℝ ∞ F) : (fun x ↦ F fun i ↦ f i x) ∈ smooth
  /-- A function that agrees near every point with a smooth function is smooth. -/
  mem_of_locally (f : S → ℝ) (hf : ∀ x, ∃ g ∈ smooth, ∀ᶠ y in 𝓝 x, f y = g y) : f ∈ smooth

namespace SikorskiSpace

variable {S R : Type*} [TopologicalSpace S] [TopologicalSpace R] [SikorskiSpace S]
  [SikorskiSpace R]

/-- A map of differential spaces is **smooth** when it pulls smooth functions back to smooth
functions (§1.1; Śniatycki, Definition 2.1.4, p. 16). -/
def Smooth (φ : S → R) : Prop :=
  ∀ f ∈ SikorskiSpace.smooth (S := R), f ∘ φ ∈ SikorskiSpace.smooth (S := S)

/-- Smooth maps of differential spaces are continuous (§1.1). -/
theorem Smooth.continuous {φ : S → R} (hφ : Smooth φ) : Continuous φ := by
  sorry

end SikorskiSpace

/-! ## Worked examples: the cone `ℝ²/ℤ₂` -/

/-- The smooth functions on `ℝ²` invariant under `v ↦ -v`; by Schwarz's theorem (§3.4) this is the
algebra of smooth functions of the cone `ℝ²/ℤ₂ ≅ {uw = v², u ≥ 0, w ≥ 0}`. -/
def evenSmooth : Subalgebra ℝ ((Fin 2 → ℝ) → ℝ) where
  carrier := {f | ContDiff ℝ ∞ f ∧ ∀ x, f (-x) = f x}
  mul_mem' {a b} ha hb := ⟨ha.1.mul hb.1, fun x ↦ by simp [ha.2 x, hb.2 x]⟩
  add_mem' {a b} ha hb := ⟨ha.1.add hb.1, fun x ↦ by simp [ha.2 x, hb.2 x]⟩
  algebraMap_mem' c := ⟨contDiff_const, fun _ ↦ rfl⟩

/-- Evaluation at the vertex of the cone. -/
def evalVertex : evenSmooth →ₐ[ℝ] ℝ :=
  (Pi.evalAlgHom ℝ (fun _ : Fin 2 → ℝ ↦ ℝ) 0).comp evenSmooth.val

/-- **The Zariski cotangent space of the cone at its vertex is three-dimensional** (§1.4 and the
Worked examples): `𝔪₀/𝔪₀²` has the basis `x², xy, y²`. Since the cone is two-dimensional away
from the vertex, it is not a manifold as a differential space, although it is homeomorphic to
`ℝ²`. -/
theorem finrank_cotangent_evenSmooth_vertex :
    Module.finrank ℝ (RingHom.ker evalVertex).Cotangent = 3 := by
  sorry

/-! ## Layer 3: invariant theory of compact groups -/

/-- A polynomial on `ℝⁿ` is **invariant** under a linear action `ρ` when its polynomial function
is. -/
def IsInvariantPoly {K : Type*} [Group K] {n : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (p : MvPolynomial (Fin n) ℝ) : Prop :=
  ∀ g x, MvPolynomial.eval ((ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) p = MvPolynomial.eval x p

/-- **Hilbert's finiteness theorem for compact groups** (§3.1; Pflaum, *Analytic and Geometric
Study of Stratified Spaces*, Theorem 4.4.2, p. 162): the invariant polynomials of a continuous
linear action of a compact group are generated by finitely many homogeneous invariants. -/
theorem exists_finset_isHomogeneous_generators_of_isInvariantPoly
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ)) :
    ∃ s : Finset (MvPolynomial (Fin n) ℝ),
      (∀ p ∈ s, (∃ d, p.IsHomogeneous d) ∧ IsInvariantPoly ρ p) ∧
        ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (s : Set (MvPolynomial (Fin n) ℝ)) := by
  sorry

/-- **Schwarz's theorem** (§3.4; Schwarz, Topology 14 (1975); Field, *Dynamics and Symmetry*,
Theorem 6.6.1, p. 217): if `σ₁, …, σₖ` generate the invariant polynomials of a continuous linear
action of a compact group, every smooth invariant function is a smooth function of `σ`. -/
theorem exists_contDiff_eq_comp_hilbertMap
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ))
    (f : (Fin n → ℝ) → ℝ) (hf : ContDiff ℝ ∞ f)
    (hfK : ∀ g x, f ((ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) = f x) :
    ∃ F : (Fin k → ℝ) → ℝ, ContDiff ℝ ∞ F ∧ ∀ x, f x = F fun i ↦ MvPolynomial.eval x (σ i) := by
  sorry

end TauCetiRoadmap.SingularPoissonGeometry
