module

import Mathlib

/-!
# Breuil–Kisin modules of semistable lattices: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti whenever their carriers are available. None of
them is statable at the pins, so the file states nothing; each headline theorem and what it lacks:

* README §1.2, *semistable lattices have finite `E`-height in every weight, with exact zero and
  pole orders*: lacks semistable representations of `G_K` (the period ring `B_st` with its Galois
  action, `D_st` and the semistability predicate, owned by PadicPeriodRings §§5.5, 6.1–6.2, 7.3),
  Hodge–Tate weights,
  and the étale realisation of Breuil–Kisin modules, which needs the action of `G_{K_∞}` on
  `W(C♭)`.
* README §2.1, *recognition of the Breuil–Kisin module inside `W(C♭) ⊗ T`*: lacks the continuous
  action of `G_{K_∞}` on `W(C♭)` induced from the Galois action on the completed algebraic closure
  of `K` and on its tilt, and the étale realisation that defines finite `E`-height.
* README §2.2, *the de Rham characterisation of the `A_inf`-span of the Breuil–Kisin module of a
  crystalline lattice*: lacks the crystalline predicate (`B_cris`), the Galois action on Mathlib's
  `BDeRham` and the space `D_dR(V)`, besides the carriers of §2.1.
* README §§5.4–5.5, *classification of semistable lattices by `(φ, Ĝ)`-modules and the crystalline
  criterion*: lacks the semistable predicate, prismatic envelopes (the rings `A^{(2)}` and
  `A^{(2)}_st`), and the action of `G_K` on `A_inf`.
* README §6.2, *Liu's independence of the uniformiser*: lacks semistable lattices and the action
  of `G_K` on `A_inf`.
* README §7.3, *classification of semistable lattices by log prismatic F-crystals*: lacks log
  prisms, the absolute logarithmic prismatic site of `𝒪_K` and crystals on it, besides the
  semistable predicate.

Mathlib's `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus` and `BDeRham` give `A_inf`, `θ`
and `B⁺_dR` without topology or Galois action. The pinned Tau Ceti has the Breuil–Kisin prism
(`TauCeti.Prism.breuilKisin`), the embedding `W(k)⟦u⟧ → A_inf`, `u ↦ [π♭]`
(`TauCeti.WittVector.kisinMap`), and `A_cris`, `B⁺_cris` of `ℂ_p` with the action of `Gal(ℚ̄_p/K)`
for `K` inside `ℚ̄_p` (`TauCeti.Perfectoid.ACris.galoisAction`,
`TauCeti.Perfectoid.BCrisPlus.galoisAction`), but no semistable period ring, and of the
Breuil–Kisin modules only the effective ones, the Kisin modules of finite `E`-height
(`TauCeti.KisinModule`, in `TauCeti/Algebra/Category/KisinModule/Basic.lean`). No weakened,
effective-weight-only or Galois-free statement is substituted for a headline theorem.
-/

namespace TauCetiRoadmap.BreuilKisinModules

end TauCetiRoadmap.BreuilKisinModules
