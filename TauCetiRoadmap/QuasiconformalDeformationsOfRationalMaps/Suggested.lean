module

public import Mathlib
public import TauCeti.Geometry.Manifold.Instances.OnePoint.Basic
public import TauCeti.Analysis.Complex.RiemannSurface.Degree
public import TauCeti.Analysis.Complex.Wirtinger.Weak
public import TauCetiRoadmap.FatouComponentsOfRationalMaps.Suggested
public import TauCetiRoadmap.PlanarQuasiconformalMaps.Suggested

/-!
# Quasiconformal deformations of rational maps: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need. Three definitions have real bodies: the space `T_f` of README 1.1, the
coboundary of README 1.2 and the pullback of a coefficient by a holomorphic map. Every other
target, with its API and its Checks, is specified in `README.md` only; in particular the deformed
maps of Layer 3 and the polynomial-like maps of Layer 4 have no declarations here.

The Fatou set, Fatou components and the types of periodic components are taken from the target
signatures of the FatouComponentsOfRationalMaps roadmap, and the vector field `qcVectorField`
from those of the PlanarQuasiconformalMaps roadmap. The last theorem,
`exists_iterate_image_connectedComponentIn_eq`, is Sullivan's theorem with every definition
unfolded to Mathlib declarations.
-/

@[expose] public section

namespace TauCetiRoadmap.QuasiconformalDeformationsOfRationalMaps

open Set Filter Function Topology MeasureTheory Polynomial
open scoped Manifold
open TauCetiRoadmap.FatouComponentsOfRationalMaps TauCetiRoadmap.PlanarQuasiconformalMaps

/-! ## Layer 1: infinitesimal deformations -/

/-- README 1.1: for a rational map `P/Q` of degree `d`, the space `T_f` of the rational functions
`N/Q²` with `deg N ≤ 2d`. -/
noncomputable def fieldsAlong (Q : ℂ[X]) (d : ℕ) : Submodule ℂ (RatFunc ℂ) :=
  (Polynomial.degreeLT ℂ (2 * d + 1)).map
    ((LinearMap.mulLeft ℂ ((algebraMap ℂ[X] (RatFunc ℂ) Q ^ 2)⁻¹)).comp
      ((Algebra.linearMap ℂ[X] (RatFunc ℂ)).restrictScalars ℂ))

/-- README 1.1: `dim T_f = 2d + 1`. -/
theorem finrank_fieldsAlong {Q : ℂ[X]} (hQ : Q ≠ 0) (d : ℕ) :
    Module.finrank ℂ (fieldsAlong Q d) = 2 * d + 1 := by
  sorry

/-- README 1.2: the coboundary `v ∘ f − f′ · v` of a vector field `v` on the plane. -/
noncomputable def coboundary (f v : ℂ → ℂ) (z : ℂ) : ℂ :=
  v (f z) - deriv f z * v z

/-- README Conventions: the pullback `(μ ∘ f) · \overline{f′}/f′` of a coefficient by a
holomorphic map. -/
noncomputable def pullbackCoefficient (f μ : ℂ → ℂ) (z : ℂ) : ℂ :=
  μ (f z) * (starRingEnd ℂ (deriv f z) / deriv f z)

/-- README 1.3: for coprime `P`, `Q` of degree at least 2, a polynomial vector field of degree at
most 2 with zero coboundary along `P/Q` is zero. -/
theorem eq_zero_of_coboundary_eq_zero {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {a : ℂ[X]} (ha : a.natDegree ≤ 2)
    (h : ∀ z : ℂ, Q.eval z ≠ 0 →
      coboundary (fun z => P.eval z / Q.eval z) (fun z => a.eval z) z = 0) :
    a = 0 := by
  sorry

/-! ## Layer 2: the dimension bound -/

/-- README 2.3, the dimension bound: among more than `2d − 2` linearly independent invariant
coefficients of `P/Q` some nontrivial combination `μ` has a continuous solution `v` of
`∂̄v = μ`, differing from `qcVectorField μ` by a polynomial of degree at most 2, with zero
coboundary. -/
theorem exists_trivial_combination {P Q : ℂ[X]} (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hd : 2 ≤ max P.natDegree Q.natDegree) {n : ℕ} (hn : 2 * max P.natDegree Q.natDegree - 2 < n)
    (μ : Fin n → ℂ → ℂ) (hμm : ∀ i, AEStronglyMeasurable (μ i) volume)
    (hμb : ∀ i, ∃ C : ℝ, ∀ᵐ z ∂volume, ‖μ i z‖ ≤ C)
    (hinv : ∀ i, pullbackCoefficient (fun z => P.eval z / Q.eval z) (μ i) =ᵐ[volume] μ i) :
    ∃ (c : Fin n → ℂ) (a : ℂ[X]), c ≠ 0 ∧ a.natDegree ≤ 2 ∧
      ∀ z : ℂ, Q.eval z ≠ 0 →
        coboundary (fun z => P.eval z / Q.eval z)
          (fun ζ => qcVectorField (fun w => ∑ i, c i * μ i w) ζ - a.eval ζ) z = 0 := by
  sorry

/-! ## Layer 5: the structure of the Fatou set -/

/-- README 5.1, recognition of triviality: a continuous function on the closure of a bounded
open set that vanishes on its boundary and solves `∂̄v = ∑ c_k (k + 1) \overline{(z − a)}^k` on a
closed disc inside, and `∂̄v = 0` off it, forces all `c_k = 0`. -/
theorem eq_zero_of_hasWeakConjWirtingerDerivOn {U : TopologicalSpace.Opens ℂ}
    (hU : Bornology.IsBounded (U : Set ℂ)) {a : ℂ} {ρ : ℝ} (hρ : 0 < ρ)
    (hB : Metric.closedBall a ρ ⊆ U) {n : ℕ} (c : Fin (n + 1) → ℂ) {v : ℂ → ℂ}
    (hv : ContinuousOn v (closure U)) (hv0 : ∀ z ∈ frontier (U : Set ℂ), v z = 0)
    (hweak : TauCeti.HasWeakConjWirtingerDerivOn volume U v
      ((Metric.closedBall a ρ).indicator fun z =>
        ∑ k : Fin (n + 1), c k * ((k : ℂ) + 1) * starRingEnd ℂ (z - a) ^ (k : ℕ))) :
    c = 0 := by
  sorry

/-- README 5.3, Sullivan's theorem: every Fatou component of a rational map of degree at least 2
is eventually periodic. -/
theorem exists_iterate_image_eq_of_isFatouComponent {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U) :
    ∃ m p : ℕ, 1 ≤ p ∧ f^[m + p] '' U = f^[m] '' U := by
  sorry

/-- README 5.4: Herman rings in more than `2d − 2` different cycles do not exist. Stated for a
family of Herman rings no two of which lie in one cycle. -/
theorem card_le_of_isHermanRing {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) {n : ℕ}
    (U : Fin n → Set (OnePoint ℂ)) (p : Fin n → ℕ) (hU : ∀ i, IsFatouComponent f (U i))
    (hp : ∀ i, 1 ≤ p i) (hper : ∀ i, f^[p i] '' U i = U i) (hring : ∀ i, IsHermanRing f (U i) (p i))
    (hcycles : ∀ i j, i ≠ j → ∀ k : ℕ, f^[k] '' U i ≠ U j) :
    n ≤ 2 * TauCeti.RiemannSurface.degree f - 2 := by
  sorry

/-- README 5.5, the structure theorem: every Fatou component is mapped by an iterate onto a
periodic component of one of the five types of the classification. -/
theorem exists_iterate_image_periodic_type {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f)
    {U : Set (OnePoint ℂ)} (hU : IsFatouComponent f U) :
    ∃ m p : ℕ, 1 ≤ p ∧ f^[p] '' (f^[m] '' U) = f^[m] '' U ∧
      (IsAttractingBasin f (f^[m] '' U) p ∨ IsSuperattractingBasin f (f^[m] '' U) p ∨
        IsParabolicBasin f (f^[m] '' U) p ∨ IsSiegelDisc f (f^[m] '' U) p ∨
        IsHermanRing f (f^[m] '' U) p) := by
  sorry

/-- README 5.5, the plain form of Sullivan's theorem. Let `P`, `Q` be coprime complex polynomials
with `Q ≠ 0` and `max (deg P) (deg Q) ≥ 2`, and `g` the continuous self-map of the sphere
`OnePoint ℂ` equal to `P(z)/Q(z)` off the roots of `Q`. Let `Φ` be the set of points with an open
neighbourhood on which the iterates of `g` are uniformly equicontinuous for the uniformity of the
compact Hausdorff space `OnePoint ℂ`. Then every connected component `C` of `Φ` satisfies
`g^[m + p] '' C = g^[m] '' C` for some `m` and some `p ≥ 1`. -/
theorem exists_iterate_image_connectedComponentIn_eq {P Q : ℂ[X]} (hPQ : IsCoprime P Q)
    (hQ : Q ≠ 0) (hd : 2 ≤ max P.natDegree Q.natDegree) {g : OnePoint ℂ → OnePoint ℂ}
    (hg : Continuous g)
    (hgPQ : ∀ z : ℂ, Q.eval z ≠ 0 → g z = ((P.eval z / Q.eval z : ℂ) : OnePoint ℂ))
    {Φ : Set (OnePoint ℂ)}
    (hΦ : Φ = {x | ∃ N : Set (OnePoint ℂ), IsOpen N ∧ x ∈ N ∧
      (letI : UniformSpace (OnePoint ℂ) := uniformSpaceOfCompactR1
       UniformEquicontinuousOn (fun n : ℕ => g^[n]) N)})
    {x : OnePoint ℂ} (hx : x ∈ Φ) :
    ∃ m p : ℕ, 1 ≤ p ∧
      g^[m + p] '' connectedComponentIn Φ x = g^[m] '' connectedComponentIn Φ x := by
  sorry

end TauCetiRoadmap.QuasiconformalDeformationsOfRationalMaps
