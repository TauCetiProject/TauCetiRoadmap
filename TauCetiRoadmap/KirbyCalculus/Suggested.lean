import Mathlib

/-!
# Kirby calculus: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is meant to state the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`. None of them is
statable at the pins, so it states none.

The headline theorems are the existence of surgery presentations (README §1.3), the theorems of
Kirby, Fenn–Rourke and Roberts (README §§3.4 and 3.5) and the characterization of δ-equivalence
(README §4.2). The pins have Tau Ceti's topological Dehn filling along solid-torus link
neighbourhoods (`TauCeti.LinkDehnFilling`), but not the carriers these theorems quantify over:

* framed links in the interior of a compact smooth 3-manifold with boundary, up to isotopy, and
  the smooth surgered manifold with its identification of boundaries (README §1.1), needed by
  all four;
* the moves O1 (blow-up), O2 (handle slide), O3 (circumcision) and O4 (Möbius move) as relations
  on such links, and the equivalence relations they generate (README §1.2), needed by §§3.4, 3.5
  and 4.2;
* the trace of a surgery, the smooth 4-manifold `M × [0, 1]` with 2-handles attached
  (README §1.1), which needs smooth handle attachment on a cornered product, needed by §4.2;
* the fundamental groupoid of the trace with a set of base points and the class
  `η ∈ H₄(π₁ W)` of the closed 4-manifold glued from two traces (README Layer 4), needed by §4.2.

Stating these theorems against stand-ins for these carriers would assert nothing about the
intended objects, so the theorems of README §§1.3, 3.4, 3.5 and 4.2 are left to the
implementation.
-/
