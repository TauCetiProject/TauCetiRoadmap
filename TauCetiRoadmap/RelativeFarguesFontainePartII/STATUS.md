<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontainePartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Gauss-norm calculus, Newt(x) for elements of B^b, infimal-convolution product rule, coefficient diagonal, completed annuli (§§0.2–0.10)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Witt identification in §2.2, the ramified Fontaine map θ_Q, and primitive equations onward (§§2.3–2.13)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"3ccf7a35dfb5e4b385befe124e56b2c4eb62448c6f8b182281e66ca41ce7fcd2","roadmap":"RelativeFarguesFontainePartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: RelativeFarguesFontainePartII

This file documents the status of the RelativeFarguesFontainePartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has begun in two places: the Legendre-transform and Newton-polygon calculus of Layer 0, and Layer 2's Q-compatible inverse limits. Both are partial. Nothing has landed for the boundary functions of Layer 1, for any layer from zeros and divisors (Layer 3) onwards, or for the curve.

### Named results

- **The Newton polygon as greatest minorant** — when some line of nonpositive slope lies below the coefficient points (n, aₙ), the real Newton polygon is the greatest lower-semicontinuous, convex, decreasing function below them ([`isGreatest_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.isGreatest_realNewtonPolygon)).
- **The Legendre transform of a Newton polygon** — at every source slope r ≥ 0 the transform is the coefficient formula infₙ(aₙ + rn), and at negative slopes it is −∞ ([`infLegendre_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.infLegendre_realNewtonPolygon)).
- **Legendre biduality** — a lower-semicontinuous function ℝ → EReal with convex epigraph that never takes the value −∞ is recovered from its transform, in the roadmap's sign convention ([`iSup_infLegendre_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/InfLegendre.html#TauCeti.iSup_infLegendre_sub)).
- **Reduction of the Q-compatible limit** — over a complete ring, reducing each coordinate identifies the Q-compatible sequences with the perfection of the residue ring ([`TwistedPreTilt.reductionEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted.html#TauCeti.TwistedPreTilt.reductionEquiv)).
- **Uniqueness of the Q-Teichmüller lift** — in equal characteristic, a lift of the identity that satisfies Q(L(a)) = L(a^(p^f)) must be the Q-Teichmüller lift [a]_Q in S⟦X⟧ ([`eq_twistedTeichmuller_of_eval`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/TwistedTeichmuller.html#TauCeti.eq_twistedTeichmuller_of_eval)).

### Notable definitions and infrastructure

- [`TwistedPreTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted.html#TauCeti.TwistedPreTilt) is the carrier R^(♭,Q) of §2.1. It is functorial in ring maps and canonically independent of the chosen lift of Frobenius, which is what the ramified Fontaine map θ_Q will be built on.
- [`TruncatedRamifiedWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Truncated.html#TauCeti.TruncatedRamifiedWittVector) supplies the finite truncations W_O,n(A) that §0.1 asks for. They commute with coefficient maps, and W_O(A) is their inverse limit ([`RamifiedWittVector.lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Truncated.html#TauCeti.RamifiedWittVector.lift)). These truncations are the input to the specialization arguments of §0.1 and to the covectors of §1.12.
- The [real Newton polygon](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.realNewtonPolygon) is defined on arbitrary data ℤ → WithTop ℝ, as a supremum of supporting lines, so that it can later be applied to the valuations of Teichmüller coefficients.

### Roadmap coverage

Layer 0 is partial. Most of §0.4 is in place: the transform, biduality, the coefficient formula, the −∞ behaviour at negative slopes, and the linear-factor check. What §0.4 still lacks is the link to elements of Bᵇ and the infimal-convolution product rule. From §0.1 only the Witt truncations have landed. The rest of Layer 0, including the Gauss-norm calculus, radial limits, completed annuli and the later sections, is untouched. Layer 2 is partial. §2.1 is essentially done. Of §2.2, the reduction comparison is present only in the form above, and its Witt-vector identification for a perfect S is absent. §§2.3–2.13 are untouched, from θ_Q through primitive equations and Lubin–Tate coordinates. Layer 1 and Layers 3–11 are untouched.

## The frontier

- **Newton polygons of period-ring elements (§0.4, §0.2)** — identify the transform of Newt(x) with the Gauss valuations v_r(x) for x in Bᵇ. This needs the finite-coefficient Gauss-norm bounds of §0.2 on the annuli supplied by VectorBundlesAndIsocrystals.
- **Product rule for polygons (§0.4)** — prove L(P ⋆ Q) = L(P) + L(Q) for infimal convolution, taking a closure where needed, so that slope multisets add under multiplication.
- **Ramified Fontaine map θ_Q (§2.3)** — construct θ_Q on W_OE(R^(♭,Q)) from the twisted ghost polynomials, which the roadmap takes from RelativeFarguesFontaine, and prove that it is surjective when residue Frobenius is surjective. The Witt-vector half of §2.2 belongs with it.
- **Coefficient diagonal (§0.1)** — construct Δ : W_OE(A) → W_OE(W_OE(A)) and its Frobenius identities, and compare the supplied annular rings. The truncations needed for the specialization argument are now available.
- **Ramified Witt covectors (§1.12)** — build CW and BW from the new finite truncations along Verschiebung. This would be the first entry into Layer 1.
