module

import Mathlib.LinearAlgebra.Isomorphisms

/-!
# Interpolation at retained places, part IV: target signatures

**This file is not the roadmap.** The roadmap is `README.md` in this folder. This file states the
roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with
`sorry`, with only the definitions they need. None of the four headline theorems is statable at
the pins, so the file declares nothing; each remains a target of the README. Its one import holds
the classical second isomorphism theorem for submodules, the counterpart of README 0.27.

Not statable at the pins:

* the sections theorem (README 2.11, and its form for every run with OffBook in 5.28(a)): for a
  run of a playhouse with OffBook, the liner `x ↦ axis (min bar (max 0 x))` satisfies the six
  fields of Bound (every section of width `x` in `[0, bar]` has dimension `unit * res x`, integral
  matrices `A` with `x + ht A ≲ y` carry the section of width `x` into that of width `y`, and the
  radix join of widths `x` and `y` at a scalar `m` with `logSize m ≈ x` has dimension at least the
  sum), and Span holds: the run is Starry, its grid motor is a scope law whose grid action has
  Canopy at rolls, and some printing of its sheets satisfies the section page. It lacks the
  internal universe and transfer (HyperfiniteLengthCategories), scales, the relations `≲` and `≈`
  and the residue field `R_G` with `res` (HyperfiniteLengthCategoriesPartII), length categories at
  a scale with their zones, objects, maps and dimensions (HyperfiniteLengthCategoriesPartIII),
  sheets, printings, plates and the section page (RestrictionSpacesOfStationsPartII), grid motors
  and grid actions (RestrictionSpacesOfStationsPartIII), playhouses, OffBook, rolls and Canopy
  (InterpolationAtRetainedPlacesPartII), runs, cables, axes, scope laws, Starry and Span
  (InterpolationAtRetainedPlacesPartIII), and the proposition PrismAPI under which the collection
  states it (PressureLawsAndTaggedPacketsPartIII).
* the cold-slot theorem (README 5.26, and its form for every run with OffBook in 5.28(b)): for a
  run with OffBook, Guard holds; that is, Span and NilSale give, for the printing of Span, a
  printing whose evaluation, branch actions and restriction are the maps whose graphs are the
  hulls of the cable relations and which satisfies Colored: the section, cold and plus pages and
  the raw sale, the cable zones of the graphs of evaluation, of branch actions and of cart masks,
  and the bound of the mask relations by the pair zones. Beyond what the sections theorem lacks, it
  lacks the cold and plus pages (RestrictionSpacesOfStationsPartII), column masks, quotes, carts and
  the raw sale (RestrictionSpacesOfStationsPartIII), NilSale, cube, card and cart adverts with Size,
  Spot and Handy (InterpolationAtRetainedPlacesPartII), pair zones, cart zones, Colored and Guard
  (InterpolationAtRetainedPlacesPartIII), restriction systems split at notches and their dial
  (InterpolationAtRetainedPlaces), and WAPI (PressureLawsAndTaggedPackets).
* the coloured printing (README 5.28(c)): every run with OffBook has a printing satisfying Colored.
  It lacks the carriers of the two theorems above.
* the second isomorphism theorem for zones (README 0.27): for zones `Y` and `T` of a wire of a
  length category at a scale, the map `Y / (Y ⊓ T) → (Y ⊔ T) / T` of the identity is bijective and
  `dim ((Y ⊔ T) / T) = dim Y - dim (Y ⊓ T)`. It lacks length categories at a scale, whose pins are
  graded by precisions and whose lengths take values in the residue field `R_G`, with their objects
  and quotients (HyperfiniteLengthCategoriesPartIII, over HyperfiniteLengthCategoriesPartII). The
  finite-length abelian categories of the pinned Tau Ceti are another notion: they carry no scale,
  no residue-valued dimension and no internal universe. The classical statement for submodules is
  Mathlib's `LinearMap.quotientInfEquivSupQuotient` and is not restated here.

The radix decoding of README 1.1(b), the separation of a radix join in 1.3(b) and the inequality of
the last seat in 2.7(b) are statable at the pins but are not headline theorems: the first two are
facts about integers and least absolute residues (Mathlib `ZMod.valMinAbs_spec`), the third is
algebra on real numbers with a floor. They stay targets of the README.
-/

namespace TauCetiRoadmap.InterpolationAtRetainedPlacesPartIV

end TauCetiRoadmap.InterpolationAtRetainedPlacesPartIV
