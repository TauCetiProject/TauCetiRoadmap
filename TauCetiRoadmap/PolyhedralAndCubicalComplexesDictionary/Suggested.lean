module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.MetricSpace.Pseudo.Defs

/-!
# Polyhedral and cubical complexes, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It would state the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, as the acceptance test of the
finished roadmap. None of them is statable at the pins, so this file declares nothing.

## Not statable at the pins

Every headline theorem of the roadmap is a statement about M_κ-polyhedral complexes or cube
complexes: cells of constant curvature, or unit cubes, glued along isometries of their faces, with
the injectivity condition on open faces of README 2.1. Neither Mathlib nor Tau Ceti has such a
complex at the pins (Tau Ceti's `TauCeti.FinitePolyhedralComplex` consists of finitely many
rational polyhedra inside one real vector space, so it has no self-gluing, no torus and no Salvetti
complex), and the construction, with its faces, canonical isometries and quotient, is the
roadmap's own Layers 2 and 4, not a simple definition. In detail:

* the length structure of the string pseudometric (2.2) and the barycentric subdivision,
  Hausdorffness and CW structure of the weak topology (3.2, 3.3) lack M_κ-polyhedral complexes,
  and for κ ≠ 0 the model spaces themselves: Mathlib's spheres carry the chordal metric, not the
  angle metric, and neither library has the hyperboloid distance in every dimension;
* the theorem that the Salvetti complex of a simple graph is a nonpositively curved special cube
  complex with fundamental group the right-angled Artin group (9.2, 9.3) lacks cube complexes,
  their vertex links and their hyperplanes;
* the comparison of the ℓ¹, ℓ² and combinatorial metrics of a cube complex (7.3) lacks cube
  complexes and their ℓ¹ and ℓ² string pseudometrics;
* the implication from property FW of order n + 1 to property FW of order n (7.4) lacks CAT(0)
  cube complexes and their automorphism groups.

The theorem on attaching 2-cells to a space along loops at a point, from which 9.2 computes the
fundamental group of a Salvetti complex, is general algebraic topology: it is stated in
AlgebraicTopology §1.7, not here.
-/

namespace TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

end TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary
