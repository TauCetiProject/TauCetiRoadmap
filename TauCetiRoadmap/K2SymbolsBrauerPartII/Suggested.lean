import Mathlib

/-!
# K₂ symbols and Brauer groups, part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems that are statable against the pinned APIs and not proved by the
pinned libraries. No headline is both, so it declares nothing.

The pinned Tau Ceti proves the Layer 2 headlines on its presented symbol algebra
`TauCeti.SymbolAlgebra`: central simplicity and degree, the splitting over any
extension containing a root of `a` and the proper-degree matrix corner, each by a
map with specified generator images. It proves the Layer 3 headlines on its total
conic sign `TauCeti.conicSymbol`: the field-generic conic/Hilbert comparison
`TauCeti.conicSymbol_eq_hilbertSymbol` and the real criterion on all field elements
`TauCeti.conicSymbol_real_eq_neg_one_iff`. It proves the algebra/Brauer dictionary on
symbols, on its symbol group `TauCeti.SymbolGroup`
(`TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass` with
`TauCeti.ClassFieldTheory.brauerSymbol_symbol`), and on the symbol group of a
nonarchimedean local field it has the local norm-residue map
`TauCeti.SymbolGroup.normResidueHom`, with its symbol formula and full-root section.
README.md names these declarations, and they are not restated here. What the dictionary
and the norm-residue map still lack at the pins is the identification of the symbol
group with the classical K₂ of the Steinberg group: the symbol map
`TauCeti.SymbolGroup.toAlgebraicK2` is defined, and its injectivity, Matsumoto's
theorem, is not proved.

The K₂ invariant comparison,
all-place reciprocity on K₂, the adic Tate symbol and coefficient diagram,
conditional and global adic torsion, the global-field Picard sequence,
the S-integer dictionaries and finite étale Chern comparison
are not statable at the pins: they lack that classical/Milnor identification and
the comparison of K₂ with K-spectra and finite K-groups. The all-weight coefficient dictionary
also lacks the coherent integer-weight finite/adic twist and field étale/Galois
comparison carriers. The arbitrary-DVR residue/localization comparison lacks
the support-purity and finite-twist cohomology carriers. S-integer coefficient
reduction lacks the finite/adic étale twist cohomology carriers. The native root
pairing and its tensor lift do exist; their routine universal-property API stays
in README.md.
-/

namespace TauCetiRoadmap.K2SymbolsBrauerPartII

end TauCetiRoadmap.K2SymbolsBrauerPartII
