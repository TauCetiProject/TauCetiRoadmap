<!--tauceti-status:v1 {"roadmap":"IsotropicConvexBodies","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 converse and weak limits; §1.3 reverse Hölder moment form for seminorms; §1.4 one-dimensional bounds; §1.5 density at the barycenter","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§§5.1–5.3 moment measures; §5.4 regular class and Monge–Ampère equation; §5.5; §5.6 (Caffarelli's Dirichlet-form theorem is done)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"aa75319706a4a2a575c7fc652cdf5473d2d2f5fc0c95aaa6897f8f5bd4797de6","roadmap":"IsotropicConvexBodies","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: IsotropicConvexBodies

This file documents the status of the IsotropicConvexBodies roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is well under way. Stability, exponential decay and moments (§1.1) are complete, and Borell's lemma with its `ψ₁` tails is proved. Layer 5 has Caffarelli's theorem in Dirichlet form, but none of the theory of moment measures. Isotropic position, sections, the thin-shell quantities and the three headline theorems (Layers 2–4 and 6–8) have not begun.

### Named results

- **Stability of log-concave measures.** Log-concave Haar densities are preserved by [convolution](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.conv), [products](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.prod), [surjective affine images](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.map_affineMap) and [marginals](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.map_linearMap). The marginals come by way of Prékopa's theorem.
- **Exponential decay and moments.** An integrable log-concave function satisfies [`f(x) ≤ A e^{−b‖x‖}`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#TauCeti.LogConcave.exists_le_mul_exp_neg_mul_norm) at every point. So a finite log-concave measure has [moments of every order](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.memLp_id).
- **Borell's lemma** — for a measure with the Prékopa–Leindler property and a symmetric convex `A`, the mass outside `tA` is at most `μ(A)(μ(Aᶜ)/μ(A))^{(t+1)/2}` ([`measure_compl_smul_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/PrekopaLeindler/Borell.html#MeasureTheory.Measure.HasPrekopaLeindler.measure_compl_smul_le)).
- **The `ψ₁` tail bound for linear functionals** — under a log-concave probability measure, [`μ{|ℓ| > t‖ℓ‖_{L^q}} ≤ exp(1 − t/9^{1/q})`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/PrekopaLeindler/Borell.html#LinearMap.measure_setOf_mul_eLpNorm_lt_le). For `q = 2` this is `e^{1−t/3}`. The same bound holds for [seminorms](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/PrekopaLeindler/Borell.html#Seminorm.measure_setOf_mul_eLpNorm_lt_le).
- **Caffarelli's theorem in Dirichlet form** — let `λ ≤ MA(u) ≤ Λ` on an open set, with `u` continuous up to the boundary and affine on it. Then `u` is [strictly convex](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/StrictConvexity.html#MeasureTheory.Measure.strictConvexOn_of_smul_le_mongeAmpereMeasure_of_eqOn_frontier) and has a [locally `(1 + CΛ/λ)⁻¹`-Hölder gradient](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/GradientHolder.html#MeasureTheory.Measure.exists_differentiableAt_and_holderOnWith_gradient_of_eqOn_frontier). Unlike the roadmap's statement, the domain does not have to be bounded.

### Notable definitions and infrastructure

- **Measures with a log-concave density.** [`HasLogConcaveDensity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity) weights a reference measure by a log-concave function. The reference measure is a parameter, so the same predicate also covers measures carried by subspaces.
- **The Prékopa–Leindler bridge.** Measures with a log-concave density [have the Prékopa–Leindler property](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.hasPrekopaLeindler), and every such measure satisfies [Borell's inequality](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.html#MeasureTheory.Measure.HasPrekopaLeindler.measure_rpow_mul_measure_rpow_le) `μ(A)^{1−θ} μ(B)^θ ≤ μ((1−θ)A + θB)`. As a result, Borell's lemma and its tail bounds apply to log-concave measures directly.

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is done.
- §1.2 is half done. The forward direction, from a log-concave density to Borell's inequality, is proved, here for nonempty null-measurable sets. The tree index has nothing for the converse (absolute continuity with a log-concave density when the measure is not carried by a hyperplane) or for closure under weak limits.
- §1.3 is done except for the reverse Hölder inequality `‖·‖_{L^q} ≤ C(q/p)‖·‖_{L^p}` for seminorms. It is not stated in that moment form.
- §§1.4–1.5 are open: the one-dimensional bounds and Fradelizi's inequality at the barycenter.

**Layer 5 is partial.** Only Caffarelli's Dirichlet-form theorem from §5.4 is done. Moment measures with their existence, uniqueness and stability (§§5.1–5.3), the Monge–Ampère equation for the regular class, the bounded Hessian (§5.5) and the weighted manifold (§5.6) are all open.

**Layers 2, 3, 4, 6, 7 and 8 are untouched.** A search of the tree index found nothing on:
- isotropic position or the isotropic constant;
- Ball's bodies or Hensley's theorem;
- `thinShellVar` or `H⁻¹` norms;
- the log-Laplace transform or the Bourgain–Milman inequality;
- the central limit theorem for convex bodies.

## The frontier

- **The density at the barycenter (§1.5).** This is Fradelizi's inequality `f(0) ≥ e^{−n} sup f`, by the Jensen and layer-cake route the README gives. All of its §1.1 inputs are now in place. Hensley's theorem and the existence of moment measures consume it.
- **One-dimensional log-concave densities (§1.4).** These are the bounds `1/12 ≤ (sup g)² s² ≤ 1` and `g(0) ≥ e^{−1} sup g`. Since §1.1 is complete, nothing blocks them.
- **Isotropic position (§2.1).** Moments of all orders are now available, so the covariance is defined. What remains is that it is positive definite and that an affine bijection brings the measure to isotropic position, unique up to isometry.
- **Reverse Hölder for seminorms (§1.3).** The tail bound for seminorms is the main input. What remains is to integrate it into the moment comparison with constant `C q/p`.
- **The converse of Borell's characterization (§1.2).** A probability measure that satisfies Borell's inequality and is not carried by a hyperplane has a log-concave density. As a consequence, an absolutely continuous weak limit of log-concave measures is log-concave.
