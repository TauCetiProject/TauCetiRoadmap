<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontainePartII","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"period-annulus comparison (§0.1); N_k bounds and uniformizer independence (§0.2); Newt(x) for elements of Bᵇ (§0.4); §0.3 and §§0.5–0.10","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"mixed-characteristic Witt identification (§2.2); kernel criterion for π-torsion-free R and [ϖ]_Q − π (§2.4); §§2.5–2.13","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.2 and §6.3 applied to B and Y, with weighted degree and topology; §6.1 and §§6.4–6.11","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"c0d79b3d125ebc19572d9512b0e5ed70e1b667e372d1691ec9e6021f063a7449","roadmap":"RelativeFarguesFontainePartII","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: RelativeFarguesFontainePartII

This file documents the status of the RelativeFarguesFontainePartII roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers have begun, and all three are partial. Layer 2 now runs through the ramified Fontaine map of §2.3 and has its kernel criterion for integral perfectoid rings. Layer 0 has the Witt-vector side of §0.1, the polygon calculus of §0.4, and part of the Gauss-norm calculus. Layer 6 has the abstract algebra behind §§6.2–6.3. Nothing has landed for the boundary functions of Layer 1, for zeros and divisors (Layers 3–5), or for the curve (Layers 7–11).

### Named results

- **Surjectivity of the ramified Fontaine map** — for a π-adically complete O-algebra R on which Frobenius is surjective modulo π, θ_Q : W_O(R^(♭,Q)) → R is onto ([`surjective_fontaineTheta`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/FontaineTheta.html#TauCeti.RamifiedWittVector.surjective_fontaineTheta)).
- **Independence of θ_Q from Q** — for two lifts Q, Q′ of the q-th power map, θ_Q′ composed with the Witt map induced by the canonical isomorphism of twisted pretilts is θ_Q ([`fontaineTheta_map_changePolynomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Uniqueness.html#TauCeti.RamifiedWittVector.fontaineTheta_map_changePolynomial)).
- **The kernel of θ_Q is principal** — for an integral perfectoid R, possibly with π-torsion, any distinguished element of ker θ_Q generates it ([`ker_fontaineTheta_eq_span_of_isDistinguished`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/IntegralPerfectoid.html#TauCeti.RamifiedWittVector.ker_fontaineTheta_eq_span_of_isDistinguished)). Such an element always exists, and the quotient by it is R. Earlier reports missed this result.
- **θ_Q is Mathlib's Fontaine map** — when O has uniformizer p and residue field 𝔽_p, θ_Q agrees with `WittVector.fontaineTheta` once the twisted pretilt is identified with Mathlib's tilt ([`fontaineTheta_eq_wittVector_fontaineTheta`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/PTypical.html#TauCeti.RamifiedWittVector.fontaineTheta_eq_wittVector_fontaineTheta)).
- **The product rule for Newton polygons** — Legendre transforms add under infimal convolution of polygons, which is how Newton polygons multiply ([`infLegendre_infConv_realNewtonPolygon`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Sequence/Int/RealNewtonPolygon.html#TauCeti.infLegendre_infConv_realNewtonPolygon)).

### Notable definitions and infrastructure

- The [twisted pretilt](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Basic.html#TauCeti.TwistedPreTilt) R^(♭,Q) carries Layer 2. It is functorial and invariant under reduction modulo suitable closed ideals. It is an O-algebra through the residue field, and it is independent of Q up to an [O-algebra isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Twisted/Algebra.html#TauCeti.TwistedPreTilt.changePolynomialOfResidueField).
- The [coefficient diagonal](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Diagonal.html#TauCeti.RamifiedWittVector.diagonal) Δ : W_π(A) → W_π(W_π(A)) has the Frobenius iterates as its ghost components. It satisfies all the Frobenius identities §0.1 asks for, and it is the input for the Witt covectors of §1.12.
- The ramified Gauss norm is nonarchimedean and [submultiplicative](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Basic.html#TauCeti.RamifiedWittVector.gaussNorm_mul_le), and [Frobenius rescales its exponent](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Basic.html#TauCeti.RamifiedWittVector.gaussNorm_frobenius): |Fx|_ρ = |x|_{qρ}. This is the identity v_r(φx) = q·v_{r/q}(x) of §0.2. Earlier reports counted §0.2 as untouched.

### Roadmap coverage

- **Layer 0 is partial.** §0.1 lacks only the comparison of relative period annuli with the completion of Bᵇ. §0.2 has the norm properties above, but a search found neither the finite-coefficient bounds N_k nor independence from the coefficient uniformizer. §0.4 is done except for the polygon Newt(x) of an element of Bᵇ. No radial limits or endpoint topologies were found for §0.3, and §§0.5–0.10 are untouched.
- **Layer 2 is partial.** §§2.1 and 2.3 are done. §2.2 is done except for the mixed-characteristic identification of a perfect S with the Q-compatible limit of W_OE(S). §2.4 is done for integral perfectoid R. The general criterion for π-torsion-free R and the generator [ϖ]_Q − π are not in the tree. §§2.5–2.13 are untouched.
- **Layer 6 is partial.** For §6.2 there is [change of uniformizer on eigenspaces](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/AlgHom.html#AlgHom.zpowEigenspaceEquiv) by multiplication by v^d, for any algebra endomorphism. For §6.3 there is the [orbit-pullback isomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeilDivisor/OrbitPullback.html#TauCeti.AlgebraicGeometry.WeilDivisor.orbitPullbackEquiv) onto φ-invariant functions that are finite on every band. Both are abstract and not yet applied to B or to Y.
- **Layer 1, Layers 3–5 and Layers 7–11 are untouched.** None of the four headline statements in Suggested.lean is in the tree.

## The frontier

- **The general kernel criterion (§2.4)** — prove ker θ_Q = (a) for π-torsion-free R whenever a_0 untilts to π times a unit. Then specialise it to [ϖ]_Q − π. The integral perfectoid case is in place, and so is the Witt-valued Q-Teichmüller lift.
- **The weighted orbit degree (§6.3)** — combine the orbit pullback with the existing [weighted degree](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeilDivisor/Basic.html#TauCeti.AlgebraicGeometry.WeilDivisor.weightedDegree), using the primitive degree as weight. Then prove that any half-open annulus (ρ^q, ρ] computes it. Instantiating it on Y needs the locally finite divisors of §3.6.
- **Mixed-characteristic half of §2.2** — identify a perfect S with the Q-compatible limit of W_OE(S) through [a]_Q. All its prerequisites are in the tree.
- **Finite-coefficient Gauss bounds (§0.2)** — prove the N_k inequalities and independence from the uniformizer. The norm and its Frobenius scaling already exist. This opens Newt(x) for elements of Bᵇ (§0.4) and the radial limits of §0.3.
- **Ramified Witt covectors (§1.12)** — build CW and BW from the finite truncations along Verschiebung. A search found nothing yet. This would be the first entry into Layer 1.
