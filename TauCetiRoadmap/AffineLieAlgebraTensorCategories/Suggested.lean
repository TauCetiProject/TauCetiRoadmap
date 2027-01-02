import Mathlib

/-!
# Tensor categories of affine Lie algebras: target signatures

The roadmap is README.md; this file is not the roadmap. It is the roadmap's acceptance test: it
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti. None of them is
statable at the pins, so the file declares nothing.

* The braided tensor category `O_κ` (§2.1) and the Kazhdan–Lusztig equivalence
  `O_κ ≃ Rep_q(G)` (§4.1): the pins have no braided tensor category of modules over an affine
  vertex operator algebra, and no category `Rep_q(G)` of type-1 modules over Lusztig's
  divided-power quantum group.
* The modular tensor category `Õ_k`, its modular data `(conj(S^{KP}), diag(exp(−2πi h_λ)))` and
  the Verlinde formula for affine Lie algebras (§§2.2, 3.4): the pins have no modular tensor
  category of `L_k(g)`-modules.
* The Kac–Peterson transformation of the normalized characters `χ_λ(τ, z)` (§3.3): the pins have
  the Kac–Moody algebra of a realization and its simple highest-weight modules
  (`TauCeti.KacMoody.IrreducibleModule`), but no untwisted affine realization attached to `g`
  and no normalized characters as functions on `ℍ × h_ℂ`; stating it would need a long encoding
  of both.
* Finkelberg's equivalence `Õ_k ≃ C(G, q, s)` and its four exceptional cases (§§5.1–5.2): besides
  `Õ_k`, the pins have no semisimplified tilting category `C(G, q, s)`.
-/

namespace TauCetiRoadmap.AffineLieAlgebraTensorCategories

end TauCetiRoadmap.AffineLieAlgebraTensorCategories
