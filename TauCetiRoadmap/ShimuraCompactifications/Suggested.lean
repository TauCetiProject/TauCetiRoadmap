import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Geometrically.Connected

/-!
# Toroidal compactifications and boundary geometry: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. These statements suggest Lean forms for particular milestones; discharging them
finishes neither a layer nor the roadmap.

One result is stated on the pinned carriers: the general scheme theorem used for global functions
on the boundary (8.55), including arbitrary base change and nonreduced bases. It requires no new
definition. The arithmetic Koecher support theorem (8.5) is proved in the pinned Tau Ceti, as
`TauCeti.HilbertCusp.bounded_cusp_support_is_positive`, and is not restated here.

The geometric headline results have no signatures here because their prerequisite objects are
absent at the pins:
* Layer 0's relative torus embeddings, properness criterion and smooth projective arithmetic refinements
  need torus torsors and arithmetic cone systems; the supplied finite complex toric schemes do not
  provide these relative objects over arbitrary coefficient rings.
* Layer 1's finite-overlap theorem needs mixed Shimura boundary data and cusp stabilizers. The supplied
  mixed Hodge structures alone do not provide those data.
* Layer 2 and Layer 3's toroidal algebraization and canonical models, and Layer 4 and Layer 5's Hecke
  maps and independence of coherent cohomology, need Shimura varieties and their toroidal models.
* Layer 6's Mumford degeneration equivalence, extension theorems and boundary Hasse determinant need
  semi-abelian families, polarized degeneration data and their Hodge bundles.
* Layer 7's integral toroidal and minimal compactifications, Hodge-line generation and the integral
  Koecher theorem need PEL moduli and the preceding degeneration objects.
* Layer 8's Hilbert compactifications, geometric Koecher and q-expansion principles, cusp-ideal
  comparison and ordinary boundary need Hilbert moduli, cusp charts and weight sheaves. Its formal
  gluing theorem needs formal algebraic spaces. The general scheme theorem below does not construct
  the boundary morphism.
* Layer 9's Hodge realization of 1-motives and its families, Deligne's equivalence (9.2), the
  polarized equivalence (9.3), the symmetric description (9.5) and the analytic quotient (9.6) need
  semi-abelian varieties and schemes, hence 1-motives. The supplied mixed Hodge structures,
  polarizations and Lie exponential do not provide them.
-/

namespace TauCetiRoadmap.ShimuraCompactifications

open CategoryTheory AlgebraicGeometry

/-- 8.55: a proper flat morphism of finite presentation with geometrically reduced, connected
fibres has only base functions, on every open after every base change (Stacks, Tag 0E0L). -/
theorem proper_flat_globalFunctions_baseChange
    {X S : Scheme} (f : X ⟶ S) [IsProper f] [Flat f]
    [LocallyOfFinitePresentation f] [GeometricallyReduced f] [GeometricallyConnected f]
    {T : Scheme} (g : T ⟶ S) (U : T.Opens) :
    Function.Bijective ((CategoryTheory.Limits.pullback.snd f g).app U) := by
  sorry

end TauCetiRoadmap.ShimuraCompactifications
