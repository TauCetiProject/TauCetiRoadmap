import Mathlib
import TauCeti.LinearAlgebra.IntegralLattice.Discriminant.Group
import TauCeti.LinearAlgebra.IntegralLattice.Examples
import TauCeti.LinearAlgebra.IntegralLattice.RootLattice.D8Plus.Isometry
import TauCeti.LinearAlgebra.IntegralLattice.Orthogonal.Sum
import TauCeti.LinearAlgebra.IntegralLattice.Scaling

/-!
# EnriquesSurfacesAndIntegralNonexistence: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned APIs: the positive-cone decomposition in the
Enriques numerical lattice, the dyadic representative comparison, and the two native
discriminant groups are those statable there, and the pinned Tau Ceti proves each, so this
file states none: `TauCeti.IntegralLattice.exists_eq_add_enriquesNumericalLattice`,
`TauCeti.existsUnique_isSquare_div_dyadicRepresentative`, and
`TauCeti.EnriquesTenCurve.natCard_discriminantGroup_firstLattice` with
`TauCeti.EnriquesTenCurve.exponent_discriminantGroup_firstLattice` and their
`secondLattice` counterparts. The pins are
Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and
Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008.

The numerical-lattice isometry of an Enriques surface is not statable at these pins:
the geometric Enriques predicate and numerical surface Picard quotient are missing.
General effective-divisor reducibility lacks the Enriques divisor/intersection
interface. The characteristic-dependent fundamental-group computation lacks the
Enriques finite-étale-cover interface. Characteristic-zero lifting after a finite Witt
extension lacks Enriques deformation and polarized-algebraization interfaces.
The canonical-cover, Picard-descent and Enriques-to-Jacobian comparison theorems
lack relative surface Picard spaces, canonical torsors and genus-one surface models.
The configuration exclusions and the restricted-configuration result in arbitrary
characteristic lack those surface and fibre carriers. The W₂ lifting criterion and
miniversal deformation theorem lack Enriques deformation functors. Finite-field
and integral nonexistence lack the Enriques predicate and its algebraic-space family
stack. None is replaced here by an abstract predicate or a bounded substitute.

Curve intersection uses negative root squares. The native discriminant quadratic
map is half the full norm modulo the integers.
-/

namespace TauCetiRoadmap.EnriquesSurfacesAndIntegralNonexistence

end TauCetiRoadmap.EnriquesSurfacesAndIntegralNonexistence
