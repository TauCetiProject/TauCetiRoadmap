import Mathlib
import TauCeti.Geometry.Diffeomorphism.FixingSubgroup.Basic
import TauCeti.Geometry.Diffeomorphism.Topology
import TauCeti.Geometry.Manifold.Instances.ClosedBall.Basic

/-!
# Pseudo-isotopy and two-parameter Cerf theory: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti:

* the pseudo-isotopy group of a closed manifold `V`, the diffeomorphisms of `V × [0, 1]` that are
  the identity on `V × {0}` (README §1.1), as Tau Ceti's relative diffeomorphism group with the
  weak Whitney topology;
* Cerf's pseudo-isotopy theorem (README §3.4): for `V` closed, simply connected and of dimension
  at least five, the pseudo-isotopy group is connected;
* its corollary for the disc (README §3.4): for `n ≥ 6` the diffeomorphism group of the closed
  `n`-disc has exactly two path components.

Not statable at the pins:

* the codimension-two strata, generic two-parameter families and the semi-local lemmas
  (Layer 2), whose carriers are CerfTheory's triad functions and generic paths, not in the pins;
* the Hatcher–Wagoner invariants and the exact sequence for `π₀` of the pseudo-isotopy group
  (Layer 4): the pins have the Steinberg group and `K₂` (`TauCeti.SteinbergGroup`,
  `TauCeti.AlgebraicK2`) but not Quillen's `K₃`, and the maps Σ, ρ and χ of the sequence are
  constructions of that layer, not simple definitions.
-/

open scoped ContDiff Manifold TauCeti.DiffeomorphWeakWhitney

namespace TauCetiRoadmap.PseudoIsotopy

universe u

/-! ## Layer 1: pseudo-isotopies and the functional reduction -/

/-- The pseudo-isotopy group of a closed smooth `n`-manifold `V` (README §1.1): the smooth
diffeomorphisms of `V × [0, 1]` that are the identity on `V × {0}` (Cerf, *La stratification
naturelle des espaces de fonctions différentiables réelles et le théorème de la pseudo-isotopie*,
Introduction, Définition 2, p. 7). -/
abbrev PseudoIsotopyGroup (n : ℕ) (V : Type u) [TopologicalSpace V]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) V] : Type u :=
  TauCeti.RelativeDiff ((𝓡 n).prod (𝓡∂ 1)) (V × Set.Icc (0 : ℝ) 1) ∞
    {p | (p.2 : ℝ) = 0}

/-! ## Layer 3: Cerf's pseudo-isotopy theorem -/

/-- **Cerf's pseudo-isotopy theorem** (Cerf, Introduction, Théorème 0, p. 8; README §3.4). For a
compact smooth manifold `V` without boundary, simply connected and of dimension at least five,
the group of pseudo-isotopies of `V`, with the weak Whitney (on a compact manifold, the `C^∞`)
topology, is connected: pseudo-isotopic diffeomorphisms of `V` are isotopic. -/
theorem connectedSpace_pseudoIsotopy (n : ℕ) (hn : 5 ≤ n) (V : Type u) [TopologicalSpace V]
    [T2Space V] [CompactSpace V] [ChartedSpace (EuclideanSpace ℝ (Fin n)) V]
    [IsManifold (𝓡 n) ∞ V] [SimplyConnectedSpace V] :
    ConnectedSpace (PseudoIsotopyGroup n V) := by
  sorry

/-- **Cerf's theorem for the disc** (Cerf, Introduction, Corollaire 2, 1°, p. 8; README §3.4). For
`n ≥ 6` every orientation-preserving diffeomorphism of the closed `n`-disc is isotopic to the
identity. Stated without orientations: the group of smooth diffeomorphisms of the closed unit ball
of `ℝⁿ`, with the weak Whitney (on a compact manifold, the `C^∞`) topology, has exactly two path
components, those of the identity and of a reflection, which are distinct because a reflection
reverses orientation. -/
theorem natCard_zerothHomotopy_diff_closedBall (n : ℕ) [NeZero n] (hn : 6 ≤ n) :
    Nat.card (ZerothHomotopy
      (TauCeti.Diff (𝓡∂ n) (Metric.closedBall (0 : EuclideanSpace ℝ (Fin n)) 1) ∞)) = 2 := by
  sorry

end TauCetiRoadmap.PseudoIsotopy
