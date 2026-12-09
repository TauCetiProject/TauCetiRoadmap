<!--tauceti-status:v1 {"roadmap":"SobolevPolynomialApproximation","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Ciarlet's geometric bounds of §2.3: ‖B‖ and ‖B⁻¹‖ against diameter over inradius, and the volume identity","state":"partial"},{"id":"Layer 3","remaining":"the representation formula of §3.5 as an identity with an explicit kernel; estimates currently use a pointwise Riesz-potential bound","state":"partial"},{"id":"Layer 4","remaining":"the sublinear and bilinear functional forms of Bramble–Hilbert (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"continuity up to the boundary (§5.3); point evaluation as a bounded functional is not visibly packaged","state":"partial"}],"readme_sha":"d72260f616026286b49b73b704bbe0c05f9acf03025254a1fff5ae67070eb9f3","roadmap":"SobolevPolynomialApproximation","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: SobolevPolynomialApproximation

This file documents the status of the SobolevPolynomialApproximation roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three main theorems are proved: Bramble–Hilbert, the embedding of `W^{k,p}` into continuous functions, and Deny–Lions. Layer 1 is complete. Four gaps remain: the functional forms of Bramble–Hilbert, Ciarlet's geometric bounds for affine maps, continuity up to the boundary, and the representation formula in its explicit-kernel form. The estimates reached their targets without that formula.

### Named results

- **The Bramble–Hilbert lemma** — on a bounded domain star-shaped with respect to a ball, for `u ∈ W^{m+1,p}`, every `j ≤ m` and every `1 ≤ p ≤ ∞`, `|u − Q^m u|_{j,p}` is at most an explicit multiple of `(diam Ω)^{m+1−j} |u|_{m+1,p}`. The constant depends only on the dimension, `m` and the chunkiness. The lemma comes with full-norm and distance-to-polynomials corollaries ([`seminorm_sub_averagedTaylorPolynomialL_ballBump_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Wkp.seminorm_sub_averagedTaylorPolynomialL_ballBump_le), [`exists_bramble_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Wkp.exists_bramble_hilbert), [`infDist_polynomialClasses_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/BrambleHilbert.html#TauCeti.Wkp.infDist_polynomialClasses_le)).
- **The embedding of `W^{k,p}` into continuous functions** — on the same domains, Sobolev functions above the critical order have continuous representatives with a pointwise bound by diameter-weighted seminorms. This is Brenner–Scott, Lemma 4.3.4, derived from the averaged Taylor polynomial rather than Morrey's theorem ([`exists_continuous_representative`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/ContinuousRepresentative/StarConvex.html#TauCeti.Wkp.exists_continuous_representative)).
- **The Deny–Lions lemma** — on a bounded connected Lipschitz domain, the norm of `W^{m+1,p}` modulo polynomials of degree at most `m` is bounded by the top seminorm, with a non-explicit constant. It is stated for every `1 ≤ p ≤ ∞`, and it also comes in a polynomial-projection form ([`exists_norm_le_quotientSeminorm_of_isLipschitzDomainWith_image`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Wkp/DenyLions.html#TauCeti.Wkp.exists_norm_le_quotientSeminorm_of_isLipschitzDomainWith_image), [projection form](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/LipschitzDomain/Wkp/DenyLions.html#TauCeti.Wkp.exists_polynomialProjection_norm_sub_le_of_isLipschitzDomainWith_image)).
- **The kernel of the top seminorm** — on a connected domain, `|u|_{m+1,p} = 0` exactly when `u` is almost everywhere a polynomial of degree at most `m` ([`seminorm_top_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Polynomial.html#TauCeti.Wkp.seminorm_top_eq_zero_iff)).
- **Density of functions smooth up to the boundary** — on open sets star-shaped with respect to a ball, restrictions of whole-space test functions are dense in `W^{k,p}` for `p < ∞`, and this fails at `p = ∞` ([`denseRange_restrictL_ofTestFunctionₗ_top_of_forall_starConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/StarConvex.html#TauCeti.Wkp.denseRange_restrictL_ofTestFunctionₗ_top_of_forall_starConvex)).

### Notable definitions and infrastructure

- **The averaged Taylor polynomial**, first as a continuous linear map on `L¹` that reproduces polynomials ([`averagedTaylorPolynomial`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/PolynomialApproximation/AveragedTaylor.html#TauCeti.averagedTaylorPolynomial)), then as a projection on Sobolev classes ([`Wkp.averagedTaylorPolynomialL`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/AveragedTaylor.html#TauCeti.Wkp.averagedTaylorPolynomialL)). Its derivative identity (Brenner–Scott, Proposition 4.1.17) reduces every higher-order estimate to the order-zero case.
- **Polynomial classes and the quotient** ([`polynomialClasses`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Polynomial.html#TauCeti.Wkp.polynomialClasses), [`quotientSeminorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/Polynomial.html#TauCeti.Wkp.quotientSeminorm)). These are the finite-dimensional, closed subspace in which Bramble–Hilbert and Deny–Lions are stated, together with the top seminorm descended to the quotient, where it is a norm.
- **Change of variables in every order** ([`compL`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/ChangeOfVariables.html#TauCeti.Wkp.compL)), including `p = ∞`. With [affine scaling](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Wkp/ChangeOfVariables/Affine.html#TauCeti.Wkp.exists_affine_scaling) of all seminorms, it supplies half of what finite-element error estimates need.

### Roadmap coverage

Layer 1 is done, §1.1–§1.8. Layers 2 to 5 are each partial, with one gap apiece:

- **Layer 2.** §2.1 and §2.2 are done, as is the affine invariance of polynomials in §2.3. Ciarlet's bounds on `‖B‖` and `‖B⁻¹‖` by diameter over inradius, and the volume identity, are missing.
- **Layer 3.** §3.1–§3.4 are done. §3.5 is not stated as an identity with an explicit kernel `K(x,z)`. Its role is played by a [pointwise Riesz-potential bound](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/PolynomialApproximation/Remainder.html#TauCeti.eNorm_sub_averagedTaylorPolynomialLp_le_rieszPotential) for smooth representatives.
- **Layer 4.** §4.1, §4.3 and §4.4 are done. The sublinear and bilinear functional forms of §4.2 are missing.
- **Layer 5.** §5.1 and §5.2 are done. Continuity up to the boundary (§5.3) is missing.

## The frontier

- **Functional forms of Bramble–Hilbert (§4.2).** The sublinear and bilinear statements should follow directly from the full-norm bound and the invariance of the top seminorm under adding polynomials. Both are in place.
- **Continuity up to the boundary (§5.3).** This applies §5.1 to the components of `D^j u`, which are available through the iterated directional derivatives, and passes to the limit along the approximants of §5.2. Every prerequisite has landed.
- **Geometric bounds for affine maps (§2.3).** Ciarlet's Theorem 3.1.3 and the volume identity remain. Combined with affine scaling, they complete the input a finite-element interpolation roadmap would consume.
- **Point evaluation and the `p = ∞` case of §5.1.** The supplied material shows the continuous representative and its bound, and a finite-exponent version. It does not show whether `p = ∞` is covered or whether evaluation at a point is packaged as a bounded linear functional.
- **The representation formula with an explicit kernel (§3.5).** Bramble–Hilbert and the embedding were proved without it. As stated, it looks optional rather than blocking.
