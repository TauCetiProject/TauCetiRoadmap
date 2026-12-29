import Mathlib

/-!
# Crystalline representations and Breuil–Kisin modules over Kummer charts: target signatures

This file is not the roadmap. The definitive document for this folder is `README.md`. This file
states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti. None of them is
stated here, for the reasons below.

At the pins Mathlib has the tilt `PreTilt`, Witt vectors, Fontaine's map
`WittVector.fontaineTheta` with its surjectivity (`surjective_fontaineTheta`), a ring
`BDeRhamPlus` and its localisation `BDeRham`, which this roadmap uses directly, `ℂ_p` as
`PadicComplex`, the algebraic closure `PadicAlgCl` and `cyclotomicCharacter`. Neither Mathlib nor
Tau Ceti has, at the pins, the action of `Gal(ℚ̄_p/ℚ_p)` on `ℂ_p` by continuous ring automorphisms
(Mathlib has only the operation `σ • x`, defined as `UniformSpace.Completion.map` of `σ`, with none
of the laws of an action) or on the tilt of its integers, Colmez's rings `A_max`, `B⁺` and
`B_max` with their Frobenius and Galois actions, the period `t`, or anything built on them:
auxiliary B_max-admissibility, Hodge–Tate jumps, the linear Frobenius, the finite
condition `H¹_f`, charts and Breuil–Kisin modules. The imported crystalline predicate instead uses
the B_cris comparison map of PadicPeriodRings §7.3; its definition needs neither
finite ℚ_p-dimension nor a chosen additional coefficient field.

* Tate's vanishing theorem (1.6 (a)). It can be stated at the pins, on Mathlib's
  `PadicComplex`, `PadicAlgCl` and `cyclotomicCharacter`, with the Galois action written through
  `UniformSpace.Completion.map`. Its vanishing clause is the `H⁰` part of PadicPeriodRings §1.9,
  whose `Suggested.lean` states it as `tateSen_H0`, and its trace bound is the normalised trace of
  PadicPeriodRings §1.6; so it is not stated a second time here.
* The fundamental exact sequence for `B_max` (1.5 (c)): it needs the `B_max` supplied by
  PadicPeriodRings §§5.1–5.3, with its Frobenius and embedding in Mathlib's `BDeRham`, and it is
  derived from the sequences for `B_cris` of PadicPeriodRings §7.4 and
  NoncommutativeAndEquivariantIwasawa §F.6. Section 1.3 reuses those carriers; its quotient and
  completion descriptions are presentation theorems.
* The existence of Kummer charts (2.4 (b)): it needs `A_inf` with its Frobenius and its Galois
  action, and the charts of 2.1.
* The rank of the finite condition (4.2 (a)): it needs `B_cris` with its Galois action, the
  Bloch–Kato group `H¹_f` of SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §1.1, the
  Hodge–Tate jumps of 3.1 and the dimension formula of PadicHodgeRegulators §1.5.
* The frame theorem for a period matrix (5.4), the radius lemma (5.5) and the frame theorem for
  Breuil–Kisin modules (5.8): they need `B⁺`, `A_max`, the Kummer frame and the ring `S_B` of a
  chart (2.1), and the modules `M(L)` and `N(L)` of 5.6, `N(L)` being the Breuil–Kisin module
  of Kisin's functor (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16) for that frame,
  placed in `W(ℂ_p^♭) ⊗ L` through the embedding without Frobenius twist.
* The limit theorem (6.2 (c)) and the local conditions at limits of traces (6.4): they need
  the auxiliary `B_max`-admissibility predicates of §3.1 and, for 6.4, the local conditions of
  GaloisRepresentationsOfUnitaryEigenforms §1.3.
* The identifications with Fontaine's theory: `B_max`-admissibility characterizes the imported
  crystalline predicate (3.5 (d)), a polynomial kills a Weil pair exactly when it vanishes at
  Fontaine's Weil–Deligne operator (3.7 (h)), and a class lies in the Bloch–Kato group `H¹_f`
  exactly when it dies in the cohomology of `B_max ⊗ T` (4.1 (e)): besides `B_max` and the objects
  of Layer 3, they need Fontaine's `A_cris` and `B_cris` with their Frobenius and Galois action,
  `D_cris`, `D_pst` with Fontaine's operators, and `H¹_f`, none of which exists at the pins.
-/

namespace TauCetiRoadmap.ShortGRH.CrystallineRepresentationsAndKisinModules

end TauCetiRoadmap.ShortGRH.CrystallineRepresentationsAndKisinModules
