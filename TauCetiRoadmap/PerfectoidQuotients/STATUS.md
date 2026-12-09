<!--tauceti-status:v1 {"roadmap":"PerfectoidQuotients","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Tor independence, delta-extension, Fontaine generator criteria, torsion removal, p-integral closure completion, remaining completed operations","state":"partial"},{"id":"Layer 1","remaining":"the relative smooth-site cover and the almost root extensions","state":"untouched"},{"id":"Layer 2","remaining":"identify R/radical(I) with the PerfectoidSpaces universal perfectoid quotient (P4.15.6)","state":"partial"}],"readme_sha":"583d1febbd54e167f6c085e90ff67590a52d2a68c1a02b0ebbd61050623726d4","roadmap":"PerfectoidQuotients","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PerfectoidQuotients

This file documents the status of the PerfectoidQuotients roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Of the four headline theorems, only bound-one `p`-power torsion is proved, together with its perfectoid consequence. Layer 2 (characteristic `p`) lacks only its comparison with the supplier's universal quotient. Layer 0 has its characteristic-`p` comparison, the torsion bound, products and the root-closure criterion, but nothing yet of Tor independence, δ-extension, Fontaine generators or torsion removal. Layer 1 has not begun.

### Named results

- **Bound-one torsion for Witt quotients**: over a perfect ring `k` of characteristic `p` and a distinguished `ξ ∈ W(k)`, the `p`-power torsion of `W(k)/(ξ)` equals its `p`-torsion ([`WittVector.IsDistinguished.torsion'_powers_eq_torsionBy`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Primitive/Torsion.html#WittVector.IsDistinguished.torsion'_powers_eq_torsionBy)).
- **`A[p^∞] = A[p]` for integral perfectoid rings**: any element killed by some power of `p` is killed by `p` (Bhatt–Morrow–Scholze, Proposition 4.19(3); [`torsion'_powers_natCast_eq_torsionBy`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/PowerTorsion.html#TauCeti.Perfectoid.IsIntegralPerfectoid.torsion'_powers_natCast_eq_torsionBy)).
- **The characteristic-`p` dictionary**: a ring of characteristic `p` is integral perfectoid exactly when it is perfect ([`isIntegralPerfectoid_iff_perfectRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Basic.html#TauCeti.Perfectoid.isIntegralPerfectoid_iff_perfectRing)). A companion version ([`isIntegralPerfectoid_iff_perfectRing_of_natCast_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Basic.html#TauCeti.Perfectoid.isIntegralPerfectoid_iff_perfectRing_of_natCast_eq_zero)) covers every ring in which `p = 0`, the zero ring included.
- **Products of integral perfectoid rings**: a product is integral perfectoid exactly when every factor is (Česnavičius–Scholze, Proposition 2.1.11(d); [`isIntegralPerfectoid_pi_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Pi.html#TauCeti.Perfectoid.isIntegralPerfectoid_pi_iff)).
- **Radical quotients are the perfectoid quotients**: the quotient of an integral perfectoid ring by an ideal containing `p` is integral perfectoid exactly when the ideal is radical ([`isIntegralPerfectoid_quotient_iff_isRadical`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/RadicalQuotient.html#TauCeti.Perfectoid.isIntegralPerfectoid_quotient_iff_isRadical)), and maps from `R ⧸ I` to integral perfectoid rings factor uniquely through `R ⧸ √I` ([`bijective_comp_factor_radical`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/RadicalQuotient.html#TauCeti.Perfectoid.bijective_comp_factor_radical)).

### Notable definitions and infrastructure

- **Principal Fontaine kernels in characteristic `p`**: a principal `ker θ` in characteristic `p` is `(p)` ([`ker_fontaineTheta_eq_span_p_of_isPrincipal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/FontaineTheta.html#WittVector.ker_fontaineTheta_eq_span_p_of_isPrincipal)). This is the idempotent argument of Bhatt–Morrow–Scholze's Lemma 3.10, and the dictionary above rests on it.
- **The root-closure criterion**: for the `p`-th power map from `A/ϖ` to `A/ϖ^p`, injectivity is equivalent to `p`-root closedness of `A` in `A[1/ϖ]` ([`frobeniusModPow_injective_iff_isPRootClosed`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Quotient/Frobenius.html#TauCeti.frobeniusModPow_injective_iff_isPRootClosed)). It is the input to the perfectoid completion of a `p`-integral closure.
- **Fontaine kernels of products**: under `A_inf(∏ Aᵢ) ≃ ∏ A_inf(Aᵢ)`, `ker θ` is the product of the kernels ([`map_wittVectorPiEquiv_ker_fontaineTheta`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Pi.html#PreTilt.map_wittVectorPiEquiv_ker_fontaineTheta)). The product theorem uses it, and it is the natural route to the tilt-of-product comparison.

### Roadmap coverage

Layer 0 is partial. §0.3's Witt torsion lemmas and the perfectoid torsion bound are done, but the cotangent consequences are not. Of §0.1, the characteristic-`p` kernel and tilt-projection statements are done. In §0.5 the root-closure criterion and its application to integral perfectoid rings are done, though the evidence does not show a `pIntegralClosure` construction or either completion theorem. Of §0.6 only products are done, and only at ring level. §0.0 (Tor independence, Fontaine base change, δ-extension), §0.2 (naturality, finite Fontaine maps, generator criteria), §0.4 (torsion removal) and §0.7 (Bhatt's fixed-field model) have nothing landed. Layer 1 is untouched. Layer 2 is partial, though all its stated algebra is in place: power-map surjectivity descends to quotients, radical quotients of perfect rings are perfect and integral perfectoid, and both the radical and Frobenius-root-ideal quotients have the universal property. The one thing not established here is the formal identification with PerfectoidSpaces' universal perfectoid quotient.

## The frontier

- **Fontaine generators** (§0.2): `ξ` generates `ker θ` exactly when its first Witt coordinate is a unit. This is the bridge from the Witt torsion lemmas to the general theory, and it needs naturality of `θ` and the finite Fontaine maps first.
- **Perfectoid completion of the `p`-integral closure** (§0.5): the closure itself and `completion_pIntegralClosure_perfectoid` remain. The injectivity half is now available from the root-closure criterion.
- **Torsion removal** (§0.4): `R/R[ϖ^∞]` is integral perfectoid, together with the fibre-product decomposition. The compatible-root annihilator identities come first.
- **Perfectoid Tor independence and δ-extension** (§0.0): neither has started. Both need PerfectoidSpaces' derived-completion and perfect-prism interfaces (P4.15.1–P4.15.2), and the cotangent results of §0.3 wait on Fontaine base change.
- **Layer 1 relative covers and root extensions**: untouched. They need the relative prismatic site and almost-module carriers from PerfectoidSpaces.
