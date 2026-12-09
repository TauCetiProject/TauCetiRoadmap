<!--tauceti-status:v1 {"roadmap":"Yamabe","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Y0","remaining":"the developing map of Y0.6: continuation, monodromy and the conformal diffeomorphism onto Sⁿ","state":"partial"},{"id":"Y1","remaining":"the simple positive first eigenfunction, the critical bootstrap (Y1.3) and the Green function (Y1.4)","state":"partial"},{"id":"Y2","remaining":"the equality cases on D¹,² (Y2.2) and the ε-transfer to closed manifolds (Y2.4)","state":"partial"},{"id":"Y3","remaining":"metric continuity of Y, smooth positive subcritical minimizers and Theorem A","state":"partial"},{"id":"Y4","state":"untouched"},{"id":"Y5","state":"untouched"},{"id":"Y6","remaining":"the Green blow-up metric, its mass, and the glued test function","state":"partial"},{"id":"Y7","state":"untouched"},{"id":"Y8","state":"untouched"},{"id":"Y9","remaining":"the Yamabe theorem, Obata's theorems and the conformal-sphere characterisation","state":"partial"},{"id":"Y10","state":"untouched"}],"readme_sha":"3d67434e2df7d9f4fd2195c2d77c5d52a169ae6e435737fbe820e03da42c1cb1","roadmap":"Yamabe","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: Yamabe

This file documents the status of the Yamabe roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Smooth conformal geometry and the weak H¹ variational setup are in place. That includes the scalar-curvature law, the Weyl–Schouten theorem on manifolds, the sharp Euclidean Sobolev inequality, Aubin's bound Y(M) ≤ Y(Sⁿ) and subcritical minimizers. Regularity, Theorem A, the developing map and every existence theorem are open. The local expansions, Aubin's strict inequality, the low-dimensional and locally conformally flat lanes, and the examples (Y4, Y5, Y7, Y8, Y10) have not begun.

### Named results

- **The scalar curvature of a conformal metric**: for ĝ = u^(4/(n−2))g with u positive, Scal_ĝ = u^(−(n+2)/(n−2)) L_g u ([`scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Analysis/PDE/Yamabe/ConformalLaplacian.html#TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian)).
- **The Weyl–Schouten theorem**: on a boundaryless manifold, a metric is locally conformally flat exactly when W = 0 in dimension at least four ([`isLocallyConformallyFlat_iff_weylTensor_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/ConformallyFlat/WeylSchouten.html#Bundle.ContMDiffRiemannianMetric.isLocallyConformallyFlat_iff_weylTensor_eq_zero)), and exactly when C = 0 in dimension three.
- **The sharp Euclidean Sobolev inequality**: a_n∫|∇u|² ≥ Y(Sⁿ)‖u‖²_(p_n) on D¹,² ([`sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/SharpSobolev.html#TauCeti.Yamabe.sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral)), proved by Schwarz rearrangement. The bubbles attain the constant.
- **Aubin's bound**: on a closed manifold of dimension n > 2, some positive smooth function has Yamabe quotient below Y(Sⁿ) + ε for every ε > 0 ([`exists_yamabeQuotient_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.exists_yamabeQuotient_lt)). The infimum is the same over H¹ as over positive smooth functions.
- **Subcritical Yamabe minimizers**: for 2 ≤ q < p_n the subcritical quotient attains its infimum at a nonnegative unit-Lq function solving the weak Euler–Lagrange equation ([`exists_subcriticalYamabeQuotient_eq_sInf_and_energyForm_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Subcritical.html#TauCeti.Yamabe.exists_subcriticalYamabeQuotient_eq_sInf_and_energyForm_eq)). These infima tend to Y as q increases to p_n when Y ≥ 0.

### Notable definitions and infrastructure

- [`weakYamabeQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.weakYamabeQuotient) is the Yamabe quotient on H¹(M). It is conformally invariant under multiplication by positive smooth factors, and its critical points are the weak solutions of the Yamabe equation. This is the setting for every compactness argument still to come.
- [`firstEigenvalue`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.firstEigenvalue) is λ₁(L_g), defined as the least Rayleigh quotient. Y has the sign of λ₁, and λ₁ is at most the mean scalar curvature, with equality exactly when Scal is constant.
- The [compact Sobolev embeddings](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Sobolev/Rellich.html#TauCeti.Manifold.SobolevH1.isCompactOperator_toLpOfLE) H¹(M) → Lq hold for q < p_n on a closed manifold, with continuity at q = p_n. They supply the direct method for the subcritical problems.

### Roadmap coverage

Y0 is partial: only the developing map of Y0.6 is missing. The conformal laws are proved. So are the H¹ forms of Y0.2–Y0.3, the round-sphere volume and stereographic change of variables of Y0.4, and Y0.5 with smooth dependence on initial data. Of Y0.6 there are only Liouville's theorem for conformal-chart transitions and bijectivity onto Sⁿ. Y1 is partial. Y1.1's embeddings, compactness and absolute values are present, and Y1.2 has the variational λ₁ with its mean-curvature bound. The simple positive first eigenfunction is not established here, and the bootstrap (Y1.3) and Green function (Y1.4) are untouched. Y2 is partial: 2.1 is done and 2.3 is extensive, but the equality cases (2.2) and the transfer to closed manifolds (2.4) are missing. Y3 is partial. Most of 3.1 is done, though metric continuity of Y and the PositiveMass 3.0 metric are not established here. Of 3.2, only the smoothness and positivity of minimizers are missing, and Theorem A (3.3) is untouched. Y6 and Y9 each still have a single milestone: the point-deletion lemma for Y6, and uniqueness for nonpositive scalar curvature for Y9. Y4, Y5, Y7, Y8 and Y10 are untouched.

## The frontier

- **Equality in the sharp Sobolev inequality**: show that the only extremals on D¹,² are nonzero multiples of bubbles U_(λ,b) (Y2.2). The rearrangement machinery is now in place.
- **The ε-transfer to closed manifolds**: prove ‖u‖²_(p_n) ≤ (a_n/Y(Sⁿ)+ε)∫|du|² + C_ε∫u² by chart localization (Y2.4). The sharp inequality and the H¹ embeddings it starts from are both in place.
- **The critical bootstrap**: prove the local elliptic estimates and the weak-to-smooth positivity bootstrap (Y1.3). This makes the subcritical minimizers smooth and positive, and it waits on the PDE layers' Lp, Schauder and Harnack estimates.
- **Theorem A**: prove the concentration-compactness argument below Y(Sⁿ) that yields a smooth positive minimizer (Y3.3). It needs Y2.4 and Y1.3.
- **The developing map**: build it by continuation and monodromy, and prove it is a conformal diffeomorphism onto Sⁿ for compact simply connected M (Y0.6). Chart transitions are now Möbius by Liouville's theorem, but the UniversalCovers lane is still needed.
