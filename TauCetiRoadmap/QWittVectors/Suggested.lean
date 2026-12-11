import Mathlib

/-!
# Arithmetic Λ-rings and q-Witt vectors: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti APIs.

The headline results, in README order, are:
* the big Witt ghost-image criterion (§1.2);
* big Witt construction (§1.3), the finite and inverse-limit big Witt power-series
  comparisons (§1.4a), étale Frobenius base change (§1.6), and finite-prime
  arithmetic fracture (§1.8);
* the integral special λ-ring/Witt-coalgebra equivalence (§2.1a), arithmetic
  Λ-perfection and perfect coverage (§§2.3–2.4);
* absolute q-Witt initiality, the Verschiebung resolution and Witt injectivity
  (§§3.2, 3.4, 3.7);
* relative q-Witt initiality and perfect-cover comparisons (§§4.3, 4.6);
* q-Witt étale base change and completion (§§5.1–5.3);
* the q-fixed cyclotomic completed coefficient Frobenius and its naturality
  under changes of arithmetic Λ-base and étale algebra (§§6.1–6.3);
* initial differential q-Witt systems, positive-degree Frobenius and differential
  base change (§§7.2, 7.5, 7.7);
* the unique framed coordinate automorphisms (§8.1), stated below on power series,
  and their complete difference calculus (§§8.2–8.4);
* framed Frobenius decomposition, framed cohomology, general-base prismatic
  specialization and iterated Frobenius décalage (§9.5a), the simultaneous prime-power
  induction, completed δ-compatible PD-presentation comparison and functorial smooth
  E∞ de Rham comparison (§§9.1, 9.5–9.7);
* smooth integer torsion-freeness and degreewise completion (§§10.1–10.2).

The pinned Tau Ceti proves the ghost-image criterion (`TauCeti.BigWitt.ghost_image`),
the big Witt construction (`TauCeti.BigWittVector`) and the finite power-series
comparison for unital rings (`TauCeti.BigWitt.truncatedPowerSeriesEquiv`), so they are
not restated here. The inverse-limit power-series comparison and étale Frobenius base
change are README targets on that carrier and are not stated here. The other
headlines, apart from the theorem stated below, are not statable at the pins. The
arithmetic results need the big Witt comonad
and its Λ-coalgebra carrier; the integral equivalence additionally needs the
supplied special λ-ring carrier. The prismatic specialization and iteration need
the bounded-prism, prismatic-cohomology and derived décalage carriers. Finite-prime
arithmetic fracture needs enhanced derived localization and completion diagrams.
The absolute and relative q-Witt results need the q-FV system categories and their
initial rings; the differential results, including the smooth torsion and completion
exports, need the differential q-Witt system and de Rham algebra carriers.
The completed coefficient Frobenius results, including their mixed-base naturality
and linearization squares, need arithmetic Λ-bases and their Adams twists as well
as derived completed scalar extension. The complete difference
calculus and framed cohomology results need the framed difference DGA and its
Frobenius; the induction and smooth comparison additionally need the differential
q-Witt algebra and enhanced E∞ algebra carriers. The PD-presentation comparison
additionally needs the δ-presentation and PD de Rham algebra carriers. These constructions are README
targets, with no substitute statements here.
-/

namespace TauCetiRoadmap.QWittVectors

namespace QWitt

/-! ## Layer 8: Complete framed difference calculus -/

/-- An étale frame has a unique series-algebra automorphism reducing to the identity
and multiplying its chosen coordinate by one plus the series variable (Wagner §4.7).
Series-algebra linearity preserves every power of the series variable. -/
theorem framedGamma_existsUnique
    (A : Type*) (R : Type*) [CommRing A] [CommRing R] [Algebra A R]
    (r : ℕ) [Algebra (MvPolynomial (Fin r) A) R]
    [IsScalarTower A (MvPolynomial (Fin r) A) R]
    [Algebra.Etale (MvPolynomial (Fin r) A) R] (i : Fin r) :
    let t : Fin r → R := fun j =>
      algebraMap (MvPolynomial (Fin r) A) R (MvPolynomial.X j)
    ∃! γ : PowerSeries R ≃ₐ[PowerSeries A] PowerSeries R,
      (∀ f : PowerSeries R,
        PowerSeries.constantCoeff (γ f) = PowerSeries.constantCoeff f) ∧
      ∀ j : Fin r, γ (PowerSeries.C (t j)) =
        (if j = i then 1 + PowerSeries.X else 1) * PowerSeries.C (t j) := by
  sorry

end QWitt

end TauCetiRoadmap.QWittVectors
