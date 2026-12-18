import Mathlib

/-!
# Kirby calculus: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

No target is stated here. The pins have Tau Ceti's topological Dehn filling along solid-torus
link neighbourhoods (`TauCeti.LinkDehnFilling`), but not the carriers the theorems quantify over:

* framed links in the interior of a compact smooth 3-manifold with boundary, up to isotopy, and
  the smooth surgered manifold with its identification of boundaries (README §1.1);
* the moves O1 (blow-up), O2 (handle slide), O3 (circumcision) and O4 (Möbius move) as relations
  on such links, and the equivalence relations they generate (README §1.2);
* the trace of a surgery, the smooth 4-manifold `M × [0, 1]` with 2-handles attached
  (README §1.1), which needs smooth handle attachment on a cornered product;
* the fundamental groupoid of the trace with a set of base points and the class
  `η ∈ H₄(π₁ W)` of the closed 4-manifold glued from two traces (README Layer 4).

Stating Kirby's theorem against stand-ins for these would assert nothing about the intended
objects, so the theorems of README §§3.4, 3.5 and 4.2 are left to the implementation.
-/
