<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontainePartII","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Newt(x) for elements of Bᵇ, Gauss-norm calculus (§0.2), coefficient diagonal Δ and annulus comparison (§0.1), radial limits and completed annuli (§§0.3, 0.5–0.10)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"mixed-characteristic Witt identification in §2.2; the ramified Fontaine map θ_Q and everything after it (§§2.3–2.13)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"c0d79b3d125ebc19572d9512b0e5ed70e1b667e372d1691ec9e6021f063a7449","roadmap":"RelativeFarguesFontainePartII","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: RelativeFarguesFontainePartII

This file documents the status of the RelativeFarguesFontainePartII roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun, and both are partial. In Layer 0, the polygon calculus of §0.4 is complete except for its link to period-ring elements. In Layer 2, §§2.1–2.2 are in place apart from the mixed-characteristic Witt identification. Nothing has landed for the boundary functions of Layer 1, for any layer from zeros and divisors (Layer 3) onwards, or for the curve.

### Named results

- **The Legendre transform of a Newton polygon** — at every source slope r ≥ 0 the transform is the coefficient formula infₙ(aₙ + rn), and at negative slopes it is −∞ ([`infLegendre_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.infLegendre_realNewtonPolygon)).
- **The product rule for Newton polygons** — transforms add under infimal convolution of polygons. When the supporting values of a sequence are the sums of two others, its polygon is their closed infimal convolution ([`infLegendre_infConv_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.infLegendre_infConv_realNewtonPolygon), [`isGreatest_realNewtonPolygon_of_intSupportingValue_eq_add`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.isGreatest_realNewtonPolygon_of_intSupportingValue_eq_add)).
- **Legendre biduality** — a lower-semicontinuous function ℝ → EReal with convex epigraph that never takes the value −∞ is recovered from its transform, in the roadmap's sign convention ([`iSup_infLegendre_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/InfLegendre.html#TauCeti.iSup_infLegendre_sub)).
- **Reduction invariance of the Q-compatible limit** — if R is complete for I ⊔ J and R/J is complete for the image of I, coordinatewise reduction modulo J is a ring isomorphism between the twisted pretilts ([`TwistedPreTilt.quotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Quotient.html#TauCeti.TwistedPreTilt.quotientEquiv)).
- **The Q-Teichmüller identification** — in equal characteristic, a perfect ring S is the twisted pretilt of S⟦X⟧, with a sent to the Q-Teichmüller lifts of its successive roots ([`TwistedPreTilt.twistedTeichmullerEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/PowerSeries.html#TauCeti.TwistedPreTilt.twistedTeichmullerEquiv)).

### Notable definitions and infrastructure

- [`TwistedPreTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Basic.html#TauCeti.TwistedPreTilt) is the carrier R^(♭,Q) of §2.1. It is functorial and independent of the chosen Frobenius lift up to canonical isomorphism, and it is now known to be invariant under reduction by suitable ideals. The ramified Fontaine map θ_Q will be built on it.
- The ramified [Dwork lift](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/DworkLift.html#TauCeti.RamifiedWittVector.dworkLift) takes a π-torsion-free algebra with a Frobenius lift to its ramified Witt vectors. Its ghost coordinates are the Frobenius iterates. It is the torsion-free form of §0.1's coefficient diagonal.
- [`TruncatedRamifiedWittVector`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Truncated.html#TauCeti.TruncatedRamifiedWittVector) supplies the finite truncations W_OE,n(A) of §0.1, with W_OE(A) as [their inverse limit](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Truncated.html#TauCeti.RamifiedWittVector.lift). Specialization arguments and the covectors of §1.12 use them as input.

### Roadmap coverage

Layer 0 is partial.

- §0.4 now has the transform, biduality, the coefficient formula, the −∞ behaviour and the infimal-convolution product rule. The product rule was listed as missing in the previous report but is in the tree. What §0.4 still lacks is the polygon Newt(x) of an actual element x of Bᵇ and its identification with the Gauss valuations v_r(x).
- §0.1 has the Witt truncations and the Dwork lift. It lacks the diagonal Δ and its identities, and the comparison of annuli.
- §§0.2–0.3 and §§0.5–0.10 are untouched.

Layer 2 is partial.

- §2.1 is done.
- §2.2 is done except for the Witt identification in mixed characteristic.
- §§2.3–2.13 are untouched, from θ_Q through primitive equations and Lubin–Tate coordinates.

Layer 1 and Layers 3–11 are untouched. That includes the four headlines in Suggested.lean, none of which is in the tree.

## The frontier

- **Ramified Fontaine map θ_Q (§2.3)** — construct θ_Q : W_OE(R^(♭,Q)) → R by a limit over the twisted ghost components, and prove it surjective when residue Frobenius is surjective. Then compare it with Mathlib's `fontaineTheta` for Q = X^p. The [twisted ramified Witt vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Basic.html#TauCeti.TwistedRamifiedWittVector) and their ghost maps are already in the tree.
- **Coefficient diagonal (§0.1)** — apply the Dwork lift to the universal torsion-free input and prove F∘Δ = W(F)∘Δ = Δ∘F and Δ([a]) = [[a]]. Then specialize to arbitrary A, including O_E/π², where ghosts are not injective.
- **Newton polygons of period-ring elements (§0.4, §0.2)** — define Newt(x) for x in Bᵇ and identify its transform with v_r(x). This needs the ramified finite-coefficient Gauss-norm bounds of §0.2, which are not established here.
- **Mixed-characteristic half of §2.2** — identify a perfect S with the Q-compatible limit of W_OE(S). This needs the Witt-valued Q-Teichmüller lift of RelativeFarguesFontaine §0.12, and a search of the tree found only the power-series lift.
- **Ramified Witt covectors (§1.12)** — build CW and BW from the finite truncations along Verschiebung. This would be the first entry into Layer 1.
