<!--tauceti-status:v1 {"roadmap":"Yamabe","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Y0","remaining":"the developing map of Y0.6: continuation, monodromy and the conformal diffeomorphism onto Sⁿ","state":"partial"},{"id":"Y1","remaining":"the local estimates and critical bootstrap (Y1.3) and the Green function (Y1.4)","state":"partial"},{"id":"Y2","remaining":"the equality cases on D¹,² (Y2.2)","state":"partial"},{"id":"Y3","remaining":"metric continuity of Y, smooth positive subcritical minimizers and Theorem A","state":"partial"},{"id":"Y4","state":"untouched"},{"id":"Y5","state":"untouched"},{"id":"Y6","remaining":"the Green blow-up metric, its mass, and the glued test function","state":"partial"},{"id":"Y7","state":"untouched"},{"id":"Y8","state":"untouched"},{"id":"Y9","remaining":"the Yamabe theorem, Obata's theorems and the conformal-sphere characterisation","state":"partial"},{"id":"Y10","remaining":"the product cylinder (10.2) and the invariant σ (10.3)","state":"partial"}],"readme_sha":"ac1cfcbef10abba440f724793043bc352f217bb246efd2371df09faed4ec5c92","roadmap":"Yamabe","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: Yamabe

This file documents the status of the Yamabe roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are done: the smooth conformal geometry, the weak H¹ variational setup, both sharp Sobolev inequalities (Euclidean and on closed manifolds up to ε), Aubin's bound, and the spectral theory of λ₁(L_g). The critical bootstrap, the Green function, Theorem A, the developing map and every existence theorem are still open. Four layers have not begun: the local expansions (Y4), Aubin's strict inequality (Y5), and the low-dimensional and locally conformally flat lanes (Y7, Y8).

### Named results

- **The scalar curvature of a conformal metric**: if ĝ = u^(4/(n−2))g with u positive, then Scal_ĝ = u^(−(n+2)/(n−2)) L_g u ([`scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian`](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Analysis/PDE/Yamabe/ConformalLaplacian.html#TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian)).
- **The Weyl–Schouten theorem**: on a boundaryless manifold, a metric is locally conformally flat exactly when W = 0 in dimension at least four ([`isLocallyConformallyFlat_iff_weylTensor_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/ConformallyFlat/WeylSchouten.html#Bundle.ContMDiffRiemannianMetric.isLocallyConformallyFlat_iff_weylTensor_eq_zero)), and exactly when C = 0 in dimension three.
- **The sharp Euclidean Sobolev inequality**: a_n∫|∇u|² ≥ Y(Sⁿ)‖u‖²_(p_n) on D¹,², with the bubbles attaining the constant ([`sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/SharpSobolev.html#TauCeti.Yamabe.sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral)).
- **The almost-sharp Sobolev inequality on closed manifolds**: for every K > a_n/Y(Sⁿ) there is a C with ‖u‖²_(p_n) ≤ K∫|∇u|² + C∫u² on H¹. This needs only a continuous metric ([`exists_integral_abs_toLp_rpow_rpow_le_mul_dirichletForm_add_mul_of_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/AlmostSharpSobolev.html#TauCeti.Yamabe.exists_integral_abs_toLp_rpow_rpow_le_mul_dirichletForm_add_mul_of_lt)).
- **Aubin's bound**: on a closed manifold of dimension n > 2, for every ε > 0 some positive smooth function has Yamabe quotient below Y(Sⁿ) + ε ([`exists_yamabeQuotient_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.exists_yamabeQuotient_lt)). The infimum is the same over H¹ as over positive smooth functions.

### Notable definitions and infrastructure

- [`weakYamabeQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.weakYamabeQuotient) is the Yamabe quotient on H¹(M). It is conformally invariant, and its critical points are the weak solutions of the Yamabe equation. It also behaves correctly under finite isometric quotient coverings, where Y(M) ≤ |G|^(2/n) Y(N).
- [`firstEigenvalue`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.firstEigenvalue) is λ₁(L_g), the least Rayleigh quotient. It has the sign of Y and is at most the mean scalar curvature. On connected M it has a [simple, smooth, positive eigenfunction](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.exists_pos_conformalLaplacian_eq_firstEigenvalue_mul), and when λ₁ > 0 the strong maximum principle follows. This is the input for the Green function.
- [Subcritical minimizers](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Subcritical.html#TauCeti.Yamabe.exists_subcriticalYamabeQuotient_eq_sInf_and_energyForm_eq) exist for 2 ≤ q < p_n: they are nonnegative, have unit Lq norm, and weakly solve the Euler–Lagrange equation. Their infima tend to Y when Y ≥ 0. These are the sequence that Theorem A must make converge.

### Roadmap coverage

Y0 is done except for the developing map of Y0.6. Of Y0.6 there are only Liouville's theorem for chart transitions and bijectivity onto Sⁿ. Y1 is done through Y1.2. The local estimates and critical bootstrap (Y1.3) and the Green function (Y1.4) have not begun; the tree has only linear elliptic regularity for Schrödinger eigenfunctions. Y2 is done except for the equality cases on D¹,² (Y2.2). Y3 is partial:
- 3.1 lacks continuity of Y under C² metric perturbation.
- 3.2 lacks smoothness and positivity of the minimizers.
- Theorem A (3.3) is untouched.

Three layers each have a single piece. Y6 has the point-deletion lemma, Y9 has uniqueness for nonpositive scalar curvature (9.2), and Y10 has 10.1's finite-cover bound and the value Y = c·Vol^(2/n) for constant c ≤ 0. The product cylinder (10.2) and σ (10.3) are absent. Y4, Y5, Y7 and Y8 are untouched.

## The frontier

- **Equality in the sharp Sobolev inequality**: show that the only extremals on D¹,² are nonzero multiples of bubbles U_(λ,b) (Y2.2). Y9.4 needs this.
- **The critical bootstrap**: prove the local Lp, Schauder and Harnack estimates and the weak-to-smooth positivity bootstrap (Y1.3). This waits on the PDE layers' estimates. It would make the subcritical minimizers smooth and positive.
- **Theorem A**: prove that below Y(Sⁿ) the minimizers are compact and yield a smooth positive minimizer (Y3.3). The ε-transfer it uses is now in place, so the remaining prerequisite is Y1.3.
- **The Green function of L_g**: construct the positive, symmetric, normalized G_p when λ₁ > 0 (Y1.4). The positive first eigenfunction and the maximum principle are available; the local estimates of Y1.3 are not.
- **The developing map**: build it by continuation and monodromy, and prove it is a conformal diffeomorphism onto Sⁿ for compact simply connected M (Y0.6). This needs the UniversalCovers lane.
