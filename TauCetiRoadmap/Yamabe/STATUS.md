<!--tauceti-status:v1 {"roadmap":"Yamabe","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Y0","remaining":"the developing map of Y0.6: continuation, monodromy and the conformal diffeomorphism onto Sⁿ","state":"partial"},{"id":"Y1","remaining":"the local estimates and critical bootstrap (Y1.3) and the Green function (Y1.4)","state":"partial"},{"id":"Y2","remaining":"the equality cases on D¹,² (Y2.2)","state":"partial"},{"id":"Y3","remaining":"metric continuity of Y, and smoothness and positivity of the subcritical and weak critical minimizers needed for Theorem A","state":"partial"},{"id":"Y4","state":"untouched"},{"id":"Y5","state":"untouched"},{"id":"Y6","remaining":"the Green blow-up metric, its mass, and the glued test function","state":"partial"},{"id":"Y7","state":"untouched"},{"id":"Y8","state":"untouched"},{"id":"Y9","remaining":"the Yamabe theorem, Obata's theorems and the conformal-sphere characterisation","state":"partial"},{"id":"Y10","remaining":"the product cylinder (10.2) and the invariant σ (10.3)","state":"partial"}],"readme_sha":"7677d70e319625e5a1eba054f8e95e47d7e3527694250bb29b22565c90f54e49","roadmap":"Yamabe","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: Yamabe

This file documents the status of the Yamabe roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The smooth conformal geometry, the weak H¹ variational setup and both sharp Sobolev inequalities are done. So are Aubin's bound, the spectral theory of λ₁(L_g) and, new here, Theorem A in weak form: a nonnegative H¹ minimizer below the sphere threshold. Still open are regularity and positivity (the critical bootstrap), the Green function, the developing map and every existence theorem beyond the weak one. The local expansions (Y4), Aubin's strict inequality (Y5) and the low-dimensional and locally conformally flat lanes (Y7, Y8) have not begun.

### Named results

- **The scalar curvature of a conformal metric** — if ĝ = u^(4/(n−2))g with u positive, then Scal_ĝ = u^(−(n+2)/(n−2)) L_g u ([`scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/ConformalLaplacian.html#TauCeti.Yamabe.scalarCurvature_rescale_eq_rpow_mul_conformalLaplacian)).
- **The Weyl–Schouten theorem** — on a boundaryless manifold, a metric is locally conformally flat exactly when W = 0 in dimension at least four, and exactly when C = 0 in dimension three ([`isLocallyConformallyFlat_iff_weylTensor_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/ConformallyFlat/WeylSchouten.html#Bundle.ContMDiffRiemannianMetric.isLocallyConformallyFlat_iff_weylTensor_eq_zero)).
- **The sharp Euclidean Sobolev inequality** — a_n∫|∇u|² ≥ Y(Sⁿ)‖u‖²_(p_n) on D¹,², with the bubbles attaining the constant ([`sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/SharpSobolev.html#TauCeti.Yamabe.sphereYamabeConstant_mul_rpow_sobolevEmbeddingL_le_conformalCoefficient_mul_integral)).
- **Aubin's bound** — on a closed manifold of dimension n > 2, for every ε > 0 some positive smooth function has Yamabe quotient below Y(Sⁿ) + ε, and the infimum is the same over H¹ as over positive smooth functions ([`exists_yamabeQuotient_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.exists_yamabeQuotient_lt)).
- **Theorem A, weak form** — if Y < Y(Sⁿ), the weak Yamabe quotient attains Y at a nonnegative w ∈ H¹ with unit critical norm that weakly solves L_g w = Y w^(p_n−1) ([`exists_weakYamabeQuotient_eq_sInf_and_energyForm_eq_of_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Compactness.html#TauCeti.Yamabe.exists_weakYamabeQuotient_eq_sInf_and_energyForm_eq_of_lt)). Smoothness and positivity of w are not yet proved.

### Notable definitions and infrastructure

- [`weakYamabeQuotient`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Sobolev.html#TauCeti.Yamabe.weakYamabeQuotient) is the Yamabe quotient on H¹(M). It is conformally invariant, its critical points are the weak solutions of the Yamabe equation, and its minimizing sequences below Y(Sⁿ) are [compact](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Compactness.html#TauCeti.Yamabe.tendsto_subseq_of_tendsto_weakYamabeQuotient).
- The [almost-sharp Sobolev inequality](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/AlmostSharpSobolev.html#TauCeti.Yamabe.exists_integral_abs_toLp_rpow_rpow_le_mul_dirichletForm_add_mul_of_lt) on closed manifolds gives ‖u‖²_(p_n) ≤ K∫|∇u|² + C∫u² on H¹ for every K > a_n/Y(Sⁿ). This is the ε-transfer that Theorem A's compactness needs.
- [`firstEigenvalue`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.firstEigenvalue) is λ₁(L_g). It has the sign of Y, and on connected M it has a [simple, smooth, positive eigenfunction](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/FirstEigenvalue.html#TauCeti.Yamabe.exists_pos_conformalLaplacian_eq_firstEigenvalue_mul); when λ₁ > 0 the strong maximum principle follows. This is the input for the Green function.

### Roadmap coverage

Y0 is done except for the developing map of Y0.6, of which only Liouville's theorem for chart transitions is in place. Y1 is done through Y1.2. The local estimates and critical bootstrap (Y1.3) and the Green function of L_g (Y1.4) have not begun: the tree has linear elliptic regularity for eigenfunctions of L_g, and Euclidean Green functions, but nothing on a manifold. Y2 is done except for the equality cases on D¹,² (Y2.2). Y3 is partial. 3.1 lacks continuity of Y under C² metric perturbation, 3.2 lacks smoothness and positivity of the subcritical minimizers, and Theorem A (3.3) is proved only as a weak nonnegative H¹ minimizer. Three layers each have a single piece. Y6 has the point-deletion lemma for fundamental groups, Y9 has uniqueness for nonpositive scalar curvature (9.2), and Y10 has 10.1's finite-cover bound and the value Y = c·Vol^(2/n) for constant c ≤ 0. Y4, Y5, Y7 and Y8 are untouched.

## The frontier

- **The critical bootstrap** — prove the local Lp, Schauder and Harnack estimates and the weak-to-smooth positivity bootstrap at the critical exponent (Y1.3). Applied to the weak minimizer now available, this would complete Theorem A. It waits on the PDE layers' estimates.
- **Equality in the sharp Sobolev inequality** — show that the only extremals on D¹,² are nonzero multiples of bubbles U_(λ,b) (Y2.2). Y9.4 needs this.
- **The Green function of L_g** — construct the positive, symmetric, normalized G_p when λ₁ > 0 (Y1.4). The positive first eigenfunction and the maximum principle are available, but the local estimates of Y1.3 are not.
- **Conformal normal coordinates** — build the conformal factor with det g = 1 + O(r^N) at a pole and the resulting curvature identities (Y4.1). Theorem B (Y5) needs only this, Layer 0 and Layer 2, with no positive-mass input.
- **The developing map** — build it by continuation and monodromy, and prove it is a conformal diffeomorphism onto Sⁿ for compact simply connected M (Y0.6). This needs the UniversalCovers lane.
