import Mathlib
import TauCeti.KnotTheory.Khovanov.EulerCharacteristic
import TauCeti.KnotTheory.PDCode.Components
import TauCeti.KnotTheory.PDCode.Oriented.Component
import TauCeti.KnotTheory.Slice.Genus
import TauCeti.KnotTheory.TorusKnot
import TauCeti.Geometry.Manifold.Instances.Sphere.Basic

/-!
# Equivariant Khovanov homology, Lee homology and Rasmussen's invariant: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and Tau Ceti and with `sorry` proofs, those headline theorems of the roadmap that are
statable there: the degree-wise lower bound for the dimension of Khovanov homology over every field
by the number of orientations whose Lee generator lies in the given cochain degree, and its case
two in cochain degree zero for a nonempty link (README §6.3), consequences of Lee's theorem and the
Lee spectral sequence; and the Milnor conjecture on the slice genus of torus knots (README §7.5),
the end point of Rasmussen's invariant. The degree-wise bound needs linking numbers of sets of
components, which are defined here from Tau Ceti's crossing signs and component traversal.

The other headline theorems are not statable at the pins, and nothing is stated in their place.

* Universality and Reidemeister invariance of the equivariant complex `C(D; A_{h,t})`, its
  comparison with Tau Ceti's Khovanov complex at `h = t = 0`, and Lee's theorem (README §§2.3,
  2.5, 3.3, 5.3) lack that complex: Tau Ceti builds the cube of resolutions over the dual numbers
  only, and the complex over a rank-two Frobenius extension is the roadmap's own construction, whose
  definition needs the face relations of its edge maps.
* The Lee spectral sequence and the graded structure of the universal homology (README §§6.2,
  6.4) lack the same complex with its quantum filtration.
* Rasmussen's invariant `s^F` and its theorems (README Layer 7: Reidemeister invariance, evenness,
  mirror, reversal, additivity, the cobordism inequality, concordance invariance, the slice-genus
  bound, the positive-diagram formula and the value on torus knots) lack `s^F`, which is defined
  from the filtered homology of `C(D; A_{1,0})` and carried to knots in `S³` through the generic
  planar presentations of KhovanovHomology, neither of which is at the pins.
* Lee's thinness theorem for alternating diagrams (README §7.6) lacks a notion of an alternating,
  reduced or connected diagram on Tau Ceti's PD-codes.
-/

universe u

namespace TauCetiRoadmap.EquivariantKhovanovHomology

open TauCeti
open scoped Manifold

/-! ## Layer 6: filtrations and the Lee spectral sequence -/

variable {n : ℕ}

/-- The component of the strand of `D` through slots `s` and `s + 2` of crossing `i`, read at its
outgoing half-edge (README Conventions 8). -/
noncomputable def strandComponent (D : OrientedPDCode n) (i : Fin n) (s : Fin 4) :
    D.Component :=
  if h : D.orientation (D.crossing i s) = true then
    D.componentOfOutgoing ⟨D.crossing i s, h⟩
  else
    D.componentOfOutgoing ⟨D.crossing i (s + 2), by
      rw [D.orientation_crossing_of_add_two_eq i rfl]
      simpa using h⟩

/-- Twice the linking number `lk(E, L ∖ E)` of the set `E` of components (`E c = true`) with the
others (README Conventions 8): the sum of the signs of the crossings whose two strands lie on
components on different sides of `E`. -/
noncomputable def twiceLinkingNumber (D : OrientedPDCode n) (E : D.Component → Bool) : ℤ :=
  ∑ i : Fin n,
    if E (strandComponent D i 0) = E (strandComponent D i 1) then 0 else D.crossingSign i

/-- **The degree-wise Lee bound** (README §6.3). For every field `F`, every planar oriented PD-code
`D` and every cochain degree `i`, `⊕ⱼ Khⁱʲ(D; F)` has dimension at least the number of
orientations of the link of `D` whose Lee generator lies in cochain degree `i`, that is, of sets `E`
of components with `2·lk(E, L ∖ E) = i` (Lee, *An endomorphism of the Khovanov invariant*,
Proposition 4.3; Rasmussen, *Khovanov homology and the slice genus*, Theorem 2.2, through the Lee
spectral sequence of Bar-Natan's theory, README §§5.3, 6.2). -/
theorem card_le_rank_khovanovHomology (F : Type u) [Field F] (D : OrientedPDCode n)
    (hD : D.toPDCode.IsPlanar) (i : ℤ) :
    (Nat.card {E : D.Component → Bool // twiceLinkingNumber D E = i} : Cardinal.{u}) ≤
      Module.rank F (DirectSum ℤ fun j ↦ (D.khovanovHomology hD F i j : Type u)) := by
  sorry

/-- **Khovanov homology in cochain degree zero** (README §6.3). For every field `F` and every
planar oriented PD-code `D` with at least one component (crossing-free circles included),
`⊕ⱼ Kh⁰ʲ(D; F)` has dimension at least two. The route is the Lee spectral sequence of Bar-Natan's
theory `X² = X`, whose roots `0` and `1` differ by a unit over every field: it starts at `Kh(D; F)`,
preserves the cochain degree, and converges to a homology whose cochain degree zero contains the
two independent generators of the orientation of `D` and of its reverse (README §§5.3, 6.2; Lee,
*An endomorphism of the Khovanov invariant*, Proposition 4.3; Turner, *Calculating Bar-Natan's
characteristic two Khovanov homology*, Theorems 3.1–3.2, over `F₂`). The Euler characteristic does
not give this: it bounds the total dimension only. -/
theorem two_le_rank_khovanovHomology_zero (F : Type u) [Field F]
    (D : OrientedPDCode n) (hD : D.toPDCode.IsPlanar) (hc : D.toPDCode.componentCount ≠ 0) :
    (2 : Cardinal.{u}) ≤
      Module.rank F (DirectSum ℤ fun j ↦ (D.khovanovHomology hD F 0 j : Type u)) := by
  sorry

/-! ## Layer 7: Rasmussen's invariant -/

section Rasmussen

attribute [local instance] finrank_euclideanSpace_fin_succ_fact

/-- **The Milnor conjecture** (README §7.5): for coprime `p, q ≥ 2` the torus knot `T(p, q)` in
`S³` has slice genus `(p − 1)(q − 1)/2` (Kronheimer–Mrowka, *Gauge theory for embedded surfaces I*;
Rasmussen, *Khovanov homology and the slice genus*, Corollary 1, whose route through Rasmussen's
invariant the roadmap follows: `s^F` has the slice-torus bounds, to which the
GlNLinkHomologyFunctoriality roadmap's deduction of the slice genus of torus knots applies; the
library's other proofs go through `τ` and through the `sl(N)` invariants `s_N` of that roadmap). -/
theorem sliceGenus_torusKnot {p q : ℤ} (hp : 2 ≤ p) (hq : 2 ≤ q) (hpq : IsCoprime p q) :
    sliceGenus (torusKnot p q hpq) = (((p - 1) * (q - 1) / 2).toNat : ℕ∞) := by
  sorry

end Rasmussen

end TauCetiRoadmap.EquivariantKhovanovHomology
