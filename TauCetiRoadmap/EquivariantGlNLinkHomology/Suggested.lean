import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Basic.Real.Basic
import TauCeti.KnotTheory.PDCode.Oriented.Component
import TauCeti.KnotTheory.Cobordism
import TauCeti.KnotTheory.Slice.Genus
import TauCeti.KnotTheory.SmoothCircle
import TauCeti.KnotTheory.TorusKnot
import TauCeti.Geometry.Manifold.Instances.Sphere

/-!
# Equivariant gl(N) link homology and the sl(N) concordance invariants: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and Tau Ceti and with `sorry` proofs, those parts of the roadmap that are statable there:
the circle polynomial of the universal ring `Λ_N`, the specialization attached to a monic
polynomial and its defining property (README §1.1); the circle algebra of a coefficient system and
its splitting at the roots when the polynomial is split separable (README §1.3); the cochain degree
of the generator of a coloring in the generalized Lee theorem (README §5.3); and the deduction of
the Milnor conjecture from any real-valued knot invariant with the slice-torus bounds, the form in
which every `s_N` gives it (README §7.2).

The other headline theorems are not statable at the pins, and nothing is stated in their place.

* The colored complexes, their invariance and their specializations (README Layers 2–4) lack the
  gl(N) foam 2-category of Foams and the DG canopolis of complexes over its disk categories.
* The split deformation theorem, the generalized Lee theorem, the spectral sequences and the
  concordance invariants `j_r`, `s_N`, `s̃_{P,α}`, `s_P^{(m)}`, `ℷ_N` and `S_N` (README Layers
  5–7) lack the same complexes and their quantum filtrations.
-/

namespace TauCetiRoadmap.EquivariantGlNLinkHomology

open Polynomial TauCeti
open scoped Manifold

/-! ## Layer 1: coefficients and circle algebras -/

section Coefficients

variable (N : ℕ)

/-- The **circle polynomial** `P_N(x) = xᴺ − e₁xᴺ⁻¹ + ⋯ + (−1)ᴺe_N` over `Λ_N = ℤ[e₁, …, e_N]`,
with `e_{i+1}` the variable `i : Fin N` (README Conventions 3). -/
noncomputable def circlePolynomial : (MvPolynomial (Fin N) ℤ)[X] :=
  X ^ N + ∑ i : Fin N, C ((-1) ^ (i.val + 1) * MvPolynomial.X i) * X ^ (N - (i.val + 1))

variable {R : Type*} [CommRing R]

/-- The **specialization** `Λ_N → R` attached to a polynomial `P = xᴺ + Σ_{k ≥ 1} p_k xᴺ⁻ᵏ`:
`e_k ↦ (−1)ᵏ p_k` (README §1.1). -/
noncomputable def specialization (P : R[X]) : MvPolynomial (Fin N) ℤ →+* R :=
  MvPolynomial.eval₂Hom (Int.castRingHom R)
    fun i ↦ (-1) ^ (i.val + 1) * P.coeff (N - (i.val + 1))

/-- The specialization of a monic polynomial of degree `N` carries the circle polynomial to it, so
that ring maps `Λ_N → R` and monic polynomials of degree `N` over `R` correspond
(README §1.1). -/
theorem map_circlePolynomial_specialization {P : R[X]} (hP : P.Monic) (hN : P.natDegree = N) :
    (circlePolynomial N).map (specialization N P) = P := by
  sorry

/-- The **circle algebra** `A_(1,P) = R[x]/(P)` of a coefficient system with polynomial `P`
(README §1.3). -/
abbrev circleAlgebra (P : R[X]) : Type _ := AdjoinRoot P

/-- `P` is **split separable** with roots `λ : Fin N → R`: it is the product of the `x − λ_i`, and
differences of distinct roots are units (README Conventions 5). -/
structure IsSplitSeparable (P : R[X]) (roots : Fin N → R) : Prop where
  eq_prod : P = ∏ i, (X - C (roots i))
  isUnit_sub : ∀ i j, i ≠ j → IsUnit (roots i - roots j)

variable {N}

theorem IsSplitSeparable.aeval_eq_zero {P : R[X]} {roots : Fin N → R}
    (h : IsSplitSeparable N P roots) : aeval roots P = 0 := by
  sorry

/-- Evaluation at the roots, `R[x]/(P) → R^N`, `x ↦ (λ_i)_i` (README §1.3). -/
noncomputable def circleAlgebraEval {P : R[X]} {roots : Fin N → R}
    (h : IsSplitSeparable N P roots) : circleAlgebra P →ₐ[R] (Fin N → R) :=
  AdjoinRoot.liftAlgHom P (Algebra.ofId R (Fin N → R)) roots (by
    simpa [aeval_def] using h.aeval_eq_zero)

/-- **The split separable circle algebra** (README §1.3): evaluation at the roots is an
isomorphism `R[x]/(P) ≅ Rᴺ`, its inverse given by the Lagrange idempotents. -/
theorem circleAlgebraEval_bijective {P : R[X]} {roots : Fin N → R}
    (h : IsSplitSeparable N P roots) : Function.Bijective (circleAlgebraEval h) := by
  sorry

end Coefficients

/-! ## Layer 5: the generalized Lee theorem -/

section Colorings

variable {n : ℕ}

/-- The component of the strand of `D` through slots `s` and `s + 2` of crossing `i`, read at its
outgoing half-edge. -/
noncomputable def strandComponent (D : OrientedPDCode n) (i : Fin n) (s : Fin 4) :
    D.Component :=
  if h : D.orientation (D.crossing i s) = true then
    D.componentOfOutgoing ⟨D.crossing i s, h⟩
  else
    D.componentOfOutgoing ⟨D.crossing i (s + 2), by
      rw [D.orientation_crossing_of_add_two_eq i rfl]
      simpa using h⟩

/-- The cochain degree of the generator `[v_c]` of a coloring `c` of the components of `D` by
roots in the generalized Lee theorem (README §5.3): the sum of the signs of the crossings between
differently colored components, that is `Σ_{i<j, c(i) ≠ c(j)} 2·lk(K_i, K_j)`. -/
noncomputable def coloringDegree {ι : Type*} [DecidableEq ι] (D : OrientedPDCode n) (c : D.Component → ι) : ℤ :=
  ∑ i : Fin n,
    if c (strandComponent D i 0) = c (strandComponent D i 1) then 0 else D.crossingSign i

end Colorings

/-! ## Layer 7: slice-torus bounds and the Milnor conjecture -/

section SliceTorus

attribute [local instance] finrank_euclideanSpace_fin_succ_fact

/-- Knots in `S³` (README Conventions 7). -/
abbrev Knot : Type :=
  SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)

/-- A real-valued knot invariant with the **slice-torus bounds** of README Conventions 8 and §7.2:
it changes by at most `2g` along a knot cobordism of genus `g`, vanishes on the unknot, and takes
the value `(p − 1)(q − 1)` on positive torus knots. Every `s_N` (README §7.2) and every reduced
invariant `s̃_{P,α}` (README §7.4) has these properties. -/
structure IsSliceTorusBound (ν : Knot → ℝ) : Prop where
  abs_sub_le : ∀ (K₀ K₁ : Knot) (g : ℕ), cobordismDistance K₀ K₁ ≤ g →
    |ν K₀ - ν K₁| ≤ 2 * g
  unknot : ν unknot = 0
  torusKnot : ∀ (p q : ℤ) (hpq : IsCoprime p q), 1 ≤ p → 1 ≤ q →
    ν (torusKnot p q hpq) = (p - 1) * (q - 1)

/-- **The Milnor conjecture from a slice-torus bound** (README §7.2): if some knot invariant has the
slice-torus bounds, then for coprime `p, q ≥ 2` the torus knot `T(p, q)` has slice genus
`(p − 1)(q − 1)/2`: the lower bound is `ν(T(p, q))/2`, and the upper bound is the genus of the
Seifert surface of the positive braid closure (GeometricTopology §§4.3, 4.11). The roadmap applies
it to `s_N` for every `N ≥ 2`. -/
theorem sliceGenus_torusKnot_of_isSliceTorusBound {ν : Knot → ℝ} (hν : IsSliceTorusBound ν)
    {p q : ℤ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hpq : IsCoprime p q) :
    sliceGenus (torusKnot p q hpq) = (((p - 1) * (q - 1) / 2).toNat : ℕ∞) := by
  sorry

end SliceTorus

end TauCetiRoadmap.EquivariantGlNLinkHomology
