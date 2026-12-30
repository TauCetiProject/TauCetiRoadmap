import TauCeti.AlgebraicGeometry.EllipticCurve.BirchSwinnertonDyer.Quotient
import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.Basic

/-!
# Elliptic curves: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones, so that contributors and
reviewers converge on names and signatures; discharging all of them finishes neither a layer nor
the roadmap.

This file states the one headline theorem of the roadmap that the pinned Tau Ceti does not prove,
against the pinned Mathlib and Tau Ceti APIs: Cassels' theorem of Layer 7, the isogeny invariance
of the Birch–Swinnerton-Dyer quotient over `ℚ`. Every carrier it mentions exists at the pins,
those beyond Mathlib's Weierstrass curves being Tau Ceti's (`TauCeti.Isogeny`,
`WeierstrassCurve.sha`, `WeierstrassCurve.bsdQuotient`), so nothing is defined here. The other
headline theorems of `README.md` (Tate's uniformisation, the classical Nagell–Lutz bound, the
isogeny invariance of the `L`-function, the Hasse bound, the Mordell–Weil theorem, the structure of
`E[N]`, the Weil pairing, the finiteness of Selmer groups, the global-minimal-model criterion,
the quadratic-twist theorems, the split multiplicative reduction of the Tate curve over a discrete
valuation ring, the Néron–Ogg–Shafarevich criteria) are proved in the pinned Tau Ceti;
`README.md` §Scope and ownership cites each by name and file, and they are not restated here.
Every headline of the roadmap is statable at the pins.
-/

namespace TauCetiRoadmap.EllipticCurves

/-! ## Layer 7: Selmer groups and Sha (AEC X.4) -/

/-- **Cassels' theorem over `ℚ`** (Cassels 1965; for abelian varieties over a global field, the
proof of Milne, *Arithmetic Duality Theorems*, I.7.3): the Birch–Swinnerton-Dyer quotient
`Ω(E) · Reg(E/ℚ) · #Ш(E/ℚ) · ∏_p c_p / #E(ℚ)_tors²` is unchanged by an isogeny defined over `ℚ`.
The period is that of a global minimal equation (`WeierstrassCurve.minimalRealPeriod`), which is
what makes the quotient an invariant of the curve; the period-free part alone is not isogeny
invariant. Finiteness of `Ш` is assumed on both sides because `bsdQuotient` is only defined under
it; Tau Ceti's `TauCeti.Isogeny.Hom.finite_sha_iff` shows that either assumption implies the
other. -/
theorem bsdQuotient_eq_of_isogeny (E₁ E₂ : WeierstrassCurve ℚ) [E₁.IsElliptic] [E₂.IsElliptic]
    [Finite E₁.sha] [Finite E₂.sha] (φ : TauCeti.Isogeny E₁.toAffine E₂.toAffine) :
    E₁.bsdQuotient = E₂.bsdQuotient :=
  sorry

end TauCetiRoadmap.EllipticCurves
