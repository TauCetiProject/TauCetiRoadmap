<!--tauceti-status:v1 {"roadmap":"Yamabe","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Y0","remaining":"the developing map of Y0.6: continuation, monodromy and the conformal diffeomorphism onto Sⁿ","state":"partial"},{"id":"Y1","remaining":"Schauder/Harnack estimates and smooth positivity of weak Yamabe solutions (Y1.3); existence of the Green function (Y1.4)","state":"partial"},{"id":"Y2","remaining":"the equality cases on D¹,² (Y2.2)","state":"partial"},{"id":"Y3","remaining":"metric continuity of Y, and smoothness and positivity of the subcritical and critical minimizers needed for Theorem A","state":"partial"},{"id":"Y4","state":"untouched"},{"id":"Y5","state":"untouched"},{"id":"Y6","remaining":"the Green blow-up metric, its mass, and the glued test function","state":"partial"},{"id":"Y7","state":"untouched"},{"id":"Y8","state":"untouched"},{"id":"Y9","remaining":"the Yamabe theorem, Obata's theorems and the conformal-sphere characterisation","state":"partial"},{"id":"Y10","remaining":"the product cylinder (10.2) and the value σ(Sⁿ) = Y(Sⁿ)","state":"partial"}],"readme_sha":"7677d70e319625e5a1eba054f8e95e47d7e3527694250bb29b22565c90f54e49","roadmap":"Yamabe","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: Yamabe

This file documents the status of the Yamabe roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Done: the smooth conformal geometry, the weak H¹ variational setup, both sharp Sobolev inequalities, Aubin's bound, the spectral theory of λ₁(L_g), the positive case of the Yamabe trichotomy, and the smooth invariant σ(M). Theorem A gives a continuous nonnegative minimizer below the sphere threshold. Its smoothness and positivity, the Green function, the developing map and every later existence theorem are still open, and Y4, Y5, Y7 and Y8 have not begun.

### Named results

- **The Weyl–Schouten theorem**: on a boundaryless manifold, a metric is locally conformally flat exactly when W = 0 in dimension at least four, and exactly when C = 0 in dimension three ([`isLocallyConformallyFlat_iff_weylTensor_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/ConformallyFlat/WeylSchouten.html#Bundle.ContMDiffRiemannianMetric.isLocallyConformallyFlat_iff_weylTensor_eq_zero)).
- **The sharp Euclidean Sobolev inequality**: a_n∫|∇u|² ≥ Y(Sⁿ)‖u‖²_(p_n) on D¹,², with the bubbles attaining the constant ([`sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/SharpSobolev.html#TauCeti.Yamabe.sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral)).
- **Aubin's bound**: on a closed manifold of dimension n > 2, the Yamabe invariant is at most Y(Sⁿ), and it is the same over H¹ as over positive smooth functions ([`exists_yamabeQuotient_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.exists_yamabeQuotient_lt)).
- **Theorem A, continuous form**: if Y < Y(Sⁿ), the weak Yamabe quotient attains Y at a nonnegative w ∈ H¹ of unit critical norm. This w weakly solves L_g w = Y w^(p_n−1) and is almost everywhere continuous ([`exists_weakYamabeQuotient_eq_sInf_and_continuous_of_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Regularity.html#TauCeti.Yamabe.exists_weakYamabeQuotient_eq_sInf_and_continuous_of_lt)). Smoothness and positivity are not yet proved.
- **The positive Yamabe invariant**: on a connected closed manifold, Y(M, [g]) > 0 exactly when [g] contains a metric of positive scalar curvature ([`sInf_weakYamabeQuotient_pos_iff_exists_mem_conformalClass_hasPositiveScalarCurvature`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.sInf_weakYamabeQuotient_pos_iff_exists_mem_conformalClass_hasPositiveScalarCurvature)). Correspondingly, σ(M) > 0 exactly when M carries such a metric ([`smoothYamabeInvariant_pos_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/SmoothInvariant.html#TauCeti.Yamabe.smoothYamabeInvariant_pos_iff)).

### Notable definitions and infrastructure

- [`weakYamabeQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.weakYamabeQuotient) is the Yamabe quotient on H¹(M). It is invariant under conformal change and under isometries, its critical points are the weak solutions of the Yamabe equation, and its minimizing sequences below Y(Sⁿ) are [compact](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Compactness.html#TauCeti.Yamabe.tendsto_subseq_of_tendsto_weakYamabeQuotient).
- [`firstEigenvalue`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.firstEigenvalue) is λ₁(L_g). It has the sign of Y, and on connected M it has a simple, smooth, positive eigenfunction. When λ₁ > 0 the strong maximum principle follows. This is the input for the Green function.
- [The Brezis–Kato integrability improvement](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sobolev/Regularity/BrezisKato.html#TauCeti.Manifold.SobolevH1.memLp_toLp_of_dirichletForm_eq) on closed manifolds is the step H¹ alone cannot supply. It starts the critical bootstrap, and it already puts every weak Yamabe solution in every L^q with q < ∞.

### Roadmap coverage

Y0 is done except for the developing map of Y0.6, of which only Liouville's theorem for chart transitions is in place. Y1 is done through Y1.2. Y1.3 has the integrability improvement and continuity of weak Yamabe solutions, but not the quantitative Schauder and Harnack estimates or the passage to smooth positive solutions. Y1.4 has the distributional [Green-function predicate](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Green.html#Bundle.ContMDiffRiemannianMetric.IsConformalLaplacianGreenFunction) and its conformal covariance, but no construction. Y2 is done except for the equality cases on D¹,² (Y2.2). Y3 is partial:
- 3.1 now has the sign equivalence with positive scalar curvature, but lacks continuity of Y under C² metric perturbation.
- 3.2 lacks smoothness and positivity of the subcritical minimizers.
- Theorem A (3.3) holds only for a continuous nonnegative weak minimizer.

Y10 has 10.1's finite-cover bound and constant nonpositive case. It also has 10.3's invariant σ with diffeomorphism invariance, the sphere bound and the sign criterion; the value σ(Sⁿ) = Y(Sⁿ) and the product cylinder (10.2) are missing. Y6 has only the point-deletion lemma, and Y9 only uniqueness for nonpositive scalar curvature (9.2). Y4, Y5, Y7 and Y8 are untouched.

## The frontier

- **Smooth positive Yamabe solutions**: take a continuous weak solution to a smooth one with Schauder estimates, then to a positive one with the strong maximum principle (Y1.3). This would complete Theorem A. A [semilinear smoothing theorem in dimension at most three](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sobolev/Regularity/Semilinear.html#TauCeti.Manifold.SobolevH1.contMDiff_of_dirichletForm_eq_semilinear) is in the tree but has not been applied to the Yamabe equation.
- **The Green function of L_g**: construct a positive, symmetric G_p normalized by L_g G_p = a_n(n−2)|S^(n−1)| δ_p when λ₁ > 0 (Y1.4). The predicate and its conformal covariance already exist.
- **Equality in the sharp Sobolev inequality**: show that the only extremals on D¹,² are nonzero multiples of bubbles U_(λ,b) (Y2.2). Y9.4 needs this.
- **Conformal normal coordinates**: build the conformal factor with det g = 1 + O(r^N) at a pole, with the resulting curvature identities (Y4.1). Theorem B (Y5) needs only this, Layer 0 and Layer 2.
- **The developing map**: build it by continuation and monodromy, and prove it is a conformal diffeomorphism onto Sⁿ for compact simply connected M (Y0.6). This needs the UniversalCovers lane.
