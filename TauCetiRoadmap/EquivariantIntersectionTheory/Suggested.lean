module

public import Mathlib

/-!
# Equivariant intersection theory and Picard groups of quotient stacks: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is where the roadmap's headline
theorems that the pinned libraries do not prove would be stated against the pinned Mathlib and Tau
Ceti, each with `sorry`. It states none: Tau Ceti proves those of Layer 0, which the README's
`*In Tau Ceti:*` lines name, and those of Layers 1–3 are not statable at the pins. The API around
each target, the special cases and the Checks stay in the README.

Not statable at the pins, with the carrier each lacks:

* 1.1–1.3 (the groupoid of `G`-linearised invertible sheaves, `Pic^G(X)`, the graded description
  over `Spec A`, the exact sequences) and 1.4 (`Pic [X/G] ≅ Pic^G(X)`, change of group, slices):
  they lack linearised invertible sheaves, which rest on the actions of group spaces
  (SchemeAndStackFoundations §1.13), and `Stacks.QCoh` (§1.22) on the quotient stack, the stack
  itself being Tau Ceti's `CategoryTheory.Over.actionQuotient`.
* 2.1–2.3 (equivariant Chow groups, their operations, classifying spaces) and 2.4
  (`Pic^G(X) ≅ A¹_G(X)`): they lack, in addition, the mixed spaces `X ×^G U` and the equivariant
  Chow groups built from them on Tau Ceti's `TauCeti.AlgebraicGeometry.Chow.ChowGroup`, with the
  Chern classes, Gysin maps and intersection products of SchemeAndStackFoundations §§5.3–5.6.
* 3.1 (weighted affine space minus a divisor), 3.2 (`Pic M_{1,1} ≅ ℤ/12`), 3.3 (the orders of
  Arsie–Vistoli and the Picard group of `[M_{0,2g+2}/𝔖_{2g+1}]`) and 3.4
  (`Pic [M_{0,n}/𝔖ₙ₋₁] ≅ ℤ/(n − 1)(n − 2)`): they lack all of the above, and the moduli stacks
  `M_{1,1}` and `M_{0,n}` (SchemeAndStackFoundations §4.15). Their graded input is Layer 0.
-/

@[expose] public section

namespace TauCetiRoadmap.EquivariantIntersectionTheory

end TauCetiRoadmap.EquivariantIntersectionTheory
