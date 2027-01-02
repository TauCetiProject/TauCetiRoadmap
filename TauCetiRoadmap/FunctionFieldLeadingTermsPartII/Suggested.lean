module

public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Perfect
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.RingTheory.LaurentSeries
public import Mathlib.Dynamics.PeriodicPts.Defs

/-!
# Function-field leading terms, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`, together with the few definitions they need.

The headline theorems of the roadmap are:

* the arithmetic package (README 3.9(b), proved in 3.12): for a family over the torus window
  `Spec 𝔽_p[T, T⁻¹] ⊂ ℙ¹_(𝔽_p)` (a dual pair of abelian schemes `A`, `D` with Néron models of their
  generic fibres over `ℙ¹_(𝔽_p)`), a height `h`, and a Selmer condition on `A` that is sound, near zero
  and has torsion-free localisation kernel, the Selmer frame of the condition is good, its cohomology
  lies in degrees `0, 1, 2`, it sits in the exact sequence
  `0 → H⁰ → A_η(K) → Q → H¹ → Ш(A_η) → 0`, `H²` maps onto the characters of `D_η(K)` with a kernel
  divisible within itself, and the cup product modulo every `n` reads the height;
* heights as local orders (README 2.7(b), proved in 2.24): valuations at the two ends on the points of
  every row extension of the Poincaré biextension whose sum on a global point is the height;
* the depth package (README 4.13(b), proved in 4.21 and, for every admissible slack, 4.25): the deep
  conditions of a family are eventually sound, near zero, with torsion-free localisation kernel, local
  quotient of order `volume(N, {0, ∞})·p^((2j−1)d)` and prime-to-`p` bijectivity on the geometric local
  groups, and at depth `C·m²` the `ℓ`-primary part of their local quotient is killed by `ℓ^⌊√m⌋`;
* the soundness of the unit condition on `𝔾_m` (README 1.5(c)), by Lang's theorem for the units of
  power series: it is stated below as `unitCondition_sound`.

Not statable at the pins, and not stated here:

* README 3.9(b) and 3.12 need families over the torus window, the frames of CrystalsAndSyntomicWindows
  Part VI (pairs of cochain complexes with a Frobenius and a restriction, good when the comparison with
  the Weil complex is a quasi-isomorphism modulo every `n`) with their cup products modulo `n`, Selmer
  conditions and the frame of a condition built from Godement complexes on the small étale site, the
  duality class on the torus, and heights in the sense of absolute degrees on good models; the pins have
  abelian schemes, Néron models and the projective line, and Mathlib has the small étale site and sheaf
  cohomology, but none of these.
* README 2.7(b) and 2.24 need, beyond these, biextensions of commutative group schemes by `𝔾_m` over a
  base with their row extensions, which the pins do not have.
* README 4.13(b), 4.21 and 4.25 need the grids, congruence cells and deep conditions of a family, the
  Lie bundle of a smooth group scheme with the local volumes and the volume of a Néron model, which the
  pins do not have.

The other targets of the README (the coinvariants lemma and Lang for units of 1.5(a), (b), the tensor
description of 1.4(a), bands and strips, counting with a cut, the killing lemma) are lemmas on the way
to these headlines; they stay in the README.
-/

@[expose] public section

namespace TauCetiRoadmap.FunctionFieldLeadingTermsPartII

/-- The geometric Frobenius `φ`, the inverse of the `p`-th power map of `k_p = AlgebraicClosure (ZMod p)`,
acting on the coefficients of a Laurent series over `k_p` (README, Conventions). -/
noncomputable def geomFrob (p : ℕ) [Fact p.Prime] (x : LaurentSeries (AlgebraicClosure (ZMod p))) :
    LaurentSeries (AlgebraicClosure (ZMod p)) :=
  x.map (frobeniusEquiv (AlgebraicClosure (ZMod p)) p).symm

/-- The geometric group of the unit condition at an end (README 1.5(c), AbelianDualityOnTori §1.5(a)):
the Laurent series over `k_p` that return under `φ` (the elements of the field `L_p^g` of periodic
series) and are units of order `0`. -/
def geoUnits (p : ℕ) [Fact p.Prime] : Set (LaurentSeries (AlgebraicClosure (ZMod p))) :=
  {x | x ∈ Function.periodicPts (geomFrob p) ∧ x ≠ 0 ∧ x.order = 0}

/-- **The unit condition is sound** (README 1.5(c)). For every prime `p`: base change from `𝔽_p((u))`
to `k_p((u))` is injective; a periodic unit of order `0` over `k_p` is fixed by `φ` exactly when it is
the base change of a unit of order `0` of `𝔽_p((u))`; and for every `n > 0`, the `n`-th power map is
bijective on the `φ`-coinvariants of the geometric group, the quotient of `geoUnits p` by its elements
`z/φ(z)`. The route is the coinvariants lemma (README 1.5(a)) with Lang's theorem for units of power
series (README 1.5(b), the `1 × 1` case of Tau Ceti's
`PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`). (OAI26lib,
SelmerComplexes/UnitSound.lean, units_sound.) -/
theorem unitCondition_sound (p : ℕ) [Fact p.Prime] :
    Function.Injective
        (fun y : LaurentSeries (ZMod p) => y.map (algebraMap (ZMod p) (AlgebraicClosure (ZMod p)))) ∧
      (∀ x ∈ geoUnits p, geomFrob p x = x ↔
        ∃ y : LaurentSeries (ZMod p), y ≠ 0 ∧ y.order = 0 ∧
          y.map (algebraMap (ZMod p) (AlgebraicClosure (ZMod p))) = x) ∧
      ∀ n : ℕ, 0 < n →
        (∀ x ∈ geoUnits p, ∃ y ∈ geoUnits p, ∃ z ∈ geoUnits p, x = y ^ n * (z / geomFrob p z)) ∧
        (∀ x ∈ geoUnits p, (∃ z ∈ geoUnits p, x ^ n = z / geomFrob p z) →
          ∃ w ∈ geoUnits p, x = w / geomFrob p w) := by
  sorry

end TauCetiRoadmap.FunctionFieldLeadingTermsPartII
