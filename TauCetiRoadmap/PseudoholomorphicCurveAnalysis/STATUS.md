<!--tauceti-status:v1 {"roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"034b54a96fe4895468ed748e1073a4e77bdc4050","ts":"2026-12-01T17:38:34Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Boundary bootstrapping for domain-dependent, inhomogeneous data; uniform compactness with varying j, manifold targets and at the boundary","state":"partial"},{"id":"Layer 6","remaining":"Fredholm theory with totally real boundary conditions; agreement with the pseudodifferential realization (PH6.4)","state":"partial"},{"id":"Layer 7","remaining":"Riemann–Roch index formula, closed and bordered; remaining Maslov index axioms; surjectivity half of the line-bundle vanishing theorem","state":"partial"}],"readme_sha":"9a89d26164fbf38a77dc5b328fc264949917a015e511bb84288c42b113dccf4f","roadmap":"PseudoholomorphicCurveAnalysis","to_sha":"034b54a96fe4895468ed748e1073a4e77bdc4050"}-->
# Status: PseudoholomorphicCurveAnalysis

This file documents the status of the PseudoholomorphicCurveAnalysis roadmap up until `034b54a` (2026-12-01T17:38:34Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are done: planar Sobolev calculus, almost complex structures with isothermal coordinates, the linear Cauchy–Riemann estimates up to a totally real boundary, and weak pseudoholomorphic maps from surfaces. Nonlinear regularity holds on surfaces, in the interior and up to the boundary, but the boundary case needs fixed homogeneous data. Fredholm theory is done on closed surfaces but not with boundary conditions. Riemann–Roch has its ingredients but not the formula.

### Named results

- **Boundary regularity of pseudoholomorphic maps** — a weak pseudoholomorphic map from a Riemann surface with boundary, sending the boundary into a totally real submanifold, is `C^(ℓ−1)` up to the boundary, and smooth for smooth `J`. It needs a `J` independent of the domain point and no inhomogeneous term ([`contMDiff_of_mapsBoundaryInto`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Bordered/Regularity.html#TauCeti.IsWeakPseudoholomorphicBordered.contMDiff_of_mapsBoundaryInto)).
- **Interior elliptic bootstrapping on surfaces** — for finite `p > 2` and `C^ℓ` domain-dependent, inhomogeneous data, a weak `W^{1,p}` solution is `W^{ℓ+1,p}_loc` ([`memWkpLocMap_succ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic/Regularity.html#TauCeti.IsWeakPseudoholomorphic.memWkpLocMap_succ)).
- **Boundary estimates with Sobolev coefficients** — McDuff–Salamon's Lemma B.4.6 and Proposition B.4.9 in full: solutions with a totally real boundary condition satisfy `W^{k+1,q}` estimates up to the axis at every order, uniformly under coefficient bounds ([`exists_eLpNormWkp_succ_le_of_isWeakCRSolutionHalf_of_hasWeakFDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/CauchyRiemann/RoughCoefficients/HalfPlane/HigherOrder/Estimate.html#TauCeti.exists_eLpNormWkp_succ_le_of_isWeakCRSolutionHalf_of_hasWeakFDerivOn)).
- **Fredholm property on closed surfaces** — real Cauchy–Riemann operators with Sobolev zeroth-order terms are Fredholm at every order, and the index depends on neither order nor exponent ([`isFredholm_perturbedSobolevSuccL`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/HigherOrder/Fredholm.html#TauCeti.IsRealCauchyRiemannOperator.isFredholm_perturbedSobolevSuccL)).
- **Cokernel duality** — McDuff–Salamon (C.1.3) on closed surfaces: the cokernel has the dimension of the kernel of the formal adjoint ([`finrank_quotient_range_sobolevL_eq_finrank_kerFormalAdjoint`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Duality.html#TauCeti.IsRealCauchyRiemannOperator.finrank_quotient_range_sobolevL_eq_finrank_kerFormalAdjoint)).

### Notable definitions and infrastructure

- **Weak pseudoholomorphic maps** ([`IsWeakPseudoholomorphic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Sobolev/Pseudoholomorphic.html#TauCeti.IsWeakPseudoholomorphic)) allow domain-dependent structures and inhomogeneous terms. They come with weak differentials, comparison with classical solutions, and invariance under biholomorphisms and target diffeomorphisms, so regularity can be proved chart by chart.
- **The Maslov index of a bundle pair** ([`maslovIndex`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/BorderedHolomorphic/DoubledBundle/MaslovIndex.html#TauCeti.FiniteRankBundleCore.maslovIndex)) is the first Chern number of the doubled bundle over the Schottky double. It is the topological side of bordered Riemann–Roch.
- **Isothermal charts on surfaces** ([`exists_isothermal_chart_ckHolder`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Isothermal.html#TauCeti.ContMDiffAlmostComplexStructure.exists_isothermal_chart_ckHolder)) gain a Hölder derivative over `J`. For smooth `J` they form an analytic atlas that induces `J` back.

### Roadmap coverage

Layers 1–4 are done. Layer 1 now includes compactness and composition continuity on half-discs for `kp > 2`. Layer 2 includes stability of totally real embeddings and the isothermal surface atlas. Layer 3 includes higher-order boundary estimates and the similarity principle up to a totally real boundary. Layer 4 includes the weak differential and the invariance laws. Layer 5 is partial. Interior bootstrapping is done. Boundary bootstrapping lacks domain-dependent and inhomogeneous data. Compactness is proved only in the interior, for a fixed domain structure and maps into a vector space. Layer 6 is partial. On closed surfaces, Fredholmness, duality, exponent and order independence, and the index invariances are done. Totally real boundary conditions and the comparison with the pseudodifferential realization (PH6.4) remain. Layer 7 is partial. The Maslov index is defined with naturality and its trivial-pair properties. The Riemann–Roch ingredients include the splitting to a line bundle, index `χ` for `∂̄` on functions, and kernel vanishing in negative degree. The formula itself, the remaining Maslov axioms and the doubling argument are open.

## The frontier

- **Boundary bootstrapping with general data (PH5.1)** — extend the bordered theorem to domain-dependent `J` and inhomogeneous `ν`. [Parametric adapted charts](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/TotallyReal/AdaptedChart/Parametric.html#TauCeti.IsTotallyRealEmbedding.exists_parametricAdaptedChart), the needed coordinate input, are in place.
- **Closed Riemann–Roch (PH7.2)** — combine the line-bundle splitting, point twisting and the trivial-bundle index into `ind D = nχ + 2c₁(E)[Σ]`. Then prove the surjectivity half of the vanishing theorem through duality.
- **Uniform compactness (PH5.2)** — allow converging domain structures `j_m` and manifold targets, and prove the boundary case with closed totally real `L`.
- **Fredholm theory with totally real boundary conditions (PH6.3)** — the bordered Green formula, duality and Fredholm property. After that, the agreement with the pseudodifferential realization (PH6.4).
- **Maslov axioms and bordered Riemann–Roch (PH7.1–7.2)** — direct sums, the loop and disc normalizations, then the doubling reduction to the closed case.
