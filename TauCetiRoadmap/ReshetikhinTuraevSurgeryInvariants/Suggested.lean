/-
Copyright (c) 2026 Jin-Cheng Guu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jin-Cheng Guu
-/
module

/-!
# Reshetikhin–Turaev surgery invariants: target signatures

The roadmap is `README.md`. This file gives suggested forms, not an exhaustive checklist;
it is not the mathematical specification.

At the pinned Tau Ceti and Mathlib revisions, the following headlines cannot yet be stated
against their actual carriers. Each omission below identifies the construction that must precede
the target. No arbitrary scalar-valued function or proposition-valued placeholder substitutes
for the category, geometric link evaluation, or surgery invariant.

* **Weighted evaluation and modular sliding (§§0.1, 1.1).**
  `TauCeti.RibbonCategory` exists in `TauCeti.CategoryTheory.Monoidal.Braided.Ribbon`, but a ribbon
  category alone does not give the geometric framed oriented tangle/link carrier, its colored
  evaluation functor, or the categorical Hopf-link S-matrix with finite simple-class labels.
  Consume DiagrammaticCoherence §§7.1, 8.1–8.2 and BraidedFusionAndModularData §3.3; then state
  evaluation of the finite formal Kirby color and both surgery-component and decorated-component
  handle-slide identities on that geometric carrier.

* **Kirby converse and relative presentation (§§0.2, 2.1).**
  `TauCeti.LinkDehnFilling` gives actual link fillings, but the common framed-link presentation
  carrier, its FourManifolds handlebody/boundary comparison and the finite Kirby-move relation
  are absent. The relative headline additionally needs a colored framed embedded-link carrier
  in the filled manifold and its transported neighborhood/framing data. The intended hypotheses
  quantify over orientation-preserving diffeomorphisms of the actual fillings or decorated pairs,
  and the conclusion is existence of the finite move sequence described in the README.
  Consume KirbyCalculus §3.4's absolute converse and Roberts' theorem with boundary. The
  filling comparison and reduction through the exterior of a standard decorated unlink
  belong here; the bordism and Cerf-theoretic completeness proofs belong to KirbyCalculus.

* **Presentation independence of `WRT_C` (§1.2).**
  The scalar invariant is not yet defined: its missing inputs are the actual modular category's
  scalar closed-link evaluation and the common surgery-presentation carrier above. Once those
  exist, define the displayed Gauss-denominator formula and state equality for any two actual
  surgery presentations whose fillings are orientation-preserving diffeomorphic, with all bridge
  choices included. The nonzero Gauss denominators come from the actual category, not numerical
  S/T matrices supplied as unrelated data.

* **Values on S³ and S¹ × S² (§1.2).**
  The native sphere/product and filling models do not yet carry the constructed `WRT_C`.
  The missing scalar evaluation and surgery bridge must precede statements `WRT_C(S³)=1` and
  `WRT_C(S¹ × S²)=Dim(C)`, with the actual category and its chosen scalar identification.

* **Weight-zero formula (§2.1).**
  The missing `WRT_C`, actual category's global dimension/Gauss sums and first-Betti/filling
  comparison prevent stating the normalization theorem. Once constructed, quantify over a
  nonzero scalar D with D²=Dim(C), retain that choice, and state the equality of
  D^(−b₁(M)−1)WRT_C(M) with D^(−m−1)κ^(−(e+−e−))F_C(L(Ω)), κ=Δ+/D.
  The exponents are integers. `sigPos` and `sigNeg` already exist;
  they are the indices of the real form of the supplied linking matrix, not new data fields.
  The Vec case D=1 must be retained when comparing the two normalizations.

* **Colored-link extension (§2.1).**
  The missing relative-presentation and colored-evaluation carriers prevent stating
  `WRT_C(M,K)`. Once they exist, define the formula with Ω on surgery components and the actual
  labels on K, and state independence under the relative move relation, including K sliding
  over a surgery component. Equality with the undecorated invariant for empty K and the same
  weight-zero normalization factor are required.

* **Orientation reversal and ribbon-equivalence transport (§1.2).**
  The actual category's mirror evaluation and the constructed invariants must first exist.
  Then state `WRT_C(−M)=WRT_(C^mirror)(M)` with the chosen mirror braiding/twist and the transported
  scalar/pivotal identifications. Complex conjugation requires additional compatible unitary
  data. Transport under ribbon equivalence uses these actual constructions.
-/

namespace TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants

end TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants
