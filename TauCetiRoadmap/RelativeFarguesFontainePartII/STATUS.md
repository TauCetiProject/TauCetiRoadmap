<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontainePartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"comparison of period annuli (§0.1); Newt(x) for elements of Bᵇ (§0.4); Gauss-norm calculus (§0.2); radial limits and completed annuli (§§0.3, 0.5–0.10)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"θ_Q under change of Q (§2.3); mixed-characteristic Witt identification (§2.2); kernel criterion and everything after it (§§2.4–2.13)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"c0d79b3d125ebc19572d9512b0e5ed70e1b667e372d1691ec9e6021f063a7449","roadmap":"RelativeFarguesFontainePartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: RelativeFarguesFontainePartII

This file documents the status of the RelativeFarguesFontainePartII roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers have begun, and both are partial. Layer 2 runs through the ramified Fontaine map θ_Q of §2.3, apart from its compatibility with changing Q and the mixed-characteristic Witt half of §2.2. Layer 0 has the polygon calculus of §0.4 and the Witt-vector half of §0.1, including the coefficient diagonal. Nothing has landed for the boundary functions of Layer 1, for any layer from zeros and divisors (Layer 3) onwards, or for the curve.

### Named results

- **Surjectivity of the ramified Fontaine map** — for a π-adically complete O-algebra R on which Frobenius is surjective modulo π, θ_Q : W_O(R^(♭,Q)) → R is onto ([`surjective_fontaineTheta`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/FontaineTheta.html#TauCeti.RamifiedWittVector.surjective_fontaineTheta)).
- **θ_Q is Mathlib's Fontaine map** — when O has uniformizer p and residue field 𝔽_p, θ_Q agrees with Mathlib's `WittVector.fontaineTheta` after the twisted pretilt is identified with Mathlib's tilt, so no second p-typical θ is introduced ([`fontaineTheta_eq_wittVector_fontaineTheta`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/PTypical.html#TauCeti.RamifiedWittVector.fontaineTheta_eq_wittVector_fontaineTheta)).
- **The product rule for Newton polygons** — Legendre transforms add under infimal convolution of polygons, which is the form in which Newton polygons multiply ([`infLegendre_infConv_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.infLegendre_infConv_realNewtonPolygon)).
- **The Legendre transform of a Newton polygon** — at every source slope r ≥ 0 the transform is the coefficient formula infₙ(aₙ + rn), and it is −∞ at negative slopes ([`infLegendre_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.infLegendre_realNewtonPolygon)).
- **Reduction invariance of the Q-compatible limit** — if R is complete for I ⊔ J and R/J is complete for the image of I, then reducing coordinatewise modulo J is a ring isomorphism between the twisted pretilts ([`TwistedPreTilt.quotientEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Quotient.html#TauCeti.TwistedPreTilt.quotientEquiv)).

### Notable definitions and infrastructure

- The [coefficient diagonal](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Diagonal.html#TauCeti.RamifiedWittVector.diagonal) Δ : W_π(A) → W_π(W_π(A)) has the Frobenius iterates as its ghost components. It carries the identities §0.1 asks for: F∘Δ = W(F)∘Δ = Δ∘F, and Δ([a]) = [[a]]. It also satisfies the counit law and coassociativity, and it agrees with the [Dwork lift](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/DworkLift.html#TauCeti.RamifiedWittVector.dworkLift) in the torsion-free case.
- The [twisted pretilt](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Basic.html#TauCeti.TwistedPreTilt) R^(♭,Q) is the carrier of Layer 2. It is functorial, independent of Q up to [canonical isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Basic.html#TauCeti.TwistedPreTilt.changePolynomial), and invariant under suitable reductions. It is an O-algebra through the residue field and is [identified with Mathlib's tilt](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/PTypical.html#TauCeti.TwistedPreTilt.preTiltEquiv) in the p-typical case.
- The Witt-valued [Q-Teichmüller representative](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Teichmuller.html#TauCeti.RamifiedWittVector.twistedTeichmuller) [a]_Q has ghost components Qₙ(a) and satisfies Q([a]_Q) = [Q(a)]_Q. The previous report said only the power-series lift was in the tree, but this lift is there too. It is the input for the mixed-characteristic half of §2.2 and for the kernel generator [ϖ]_Q − π of §2.4.

### Roadmap coverage

**Layer 0 is partial.**
- §0.1 has truncations, the Dwork lift and the diagonal with all its listed identities. It lacks the comparison of relative period annuli with the completion of Bᵇ.
- §0.4 is complete except for the polygon Newt(x) of an actual element of Bᵇ and its link to the Gauss valuations v_r(x).
- §§0.2–0.3 and §§0.5–0.10 are untouched.

**Layer 2 is partial.**
- §2.1 is done.
- §2.2 is done except for the mixed-characteristic identification of a perfect S with the Q-compatible limit of W_OE(S). A search found only the equal-characteristic identification.
- §2.3 has the construction, naturality, surjectivity, the Teichmüller value and the p-typical comparison. A search found no compatibility of θ_Q with changing Q.
- §§2.4–2.13 are untouched.

**Layer 1 and Layers 3–11 are untouched.** None of the four headline statements in Suggested.lean is in the tree.

## The frontier

- **Principal kernel criterion for θ_Q (§2.4)** — for π-torsion-free R, show that ker θ_Q is generated by an element whose zeroth coefficient untilts to π times a unit. Specialize this to [ϖ]_Q − π. θ_Q and the Witt-valued [a]_Q are both in the tree, and nothing for the kernel is.
- **θ_Q under change of Q (§2.3)** — prove that θ_Q commutes with the canonical isomorphisms `changePolynomial` and the matching twisted-Witt identification. This is the last listed property of §2.3.
- **Mixed-characteristic half of §2.2** — identify a perfect S with the Q-compatible limit of W_OE(S) through [a]_Q. Its prerequisite, the Witt-valued lift, is now in the tree. Only the identification itself remains.
- **Newton polygons of period-ring elements (§0.4, §0.2)** — define Newt(x) for x in Bᵇ and identify its transform with v_r(x). This needs the ramified Gauss-norm calculus of §0.2, which is not established here.
- **Ramified Witt covectors (§1.12)** — build CW and BW from the finite truncations along Verschiebung. With the diagonal in place, this would be the first entry into Layer 1.
