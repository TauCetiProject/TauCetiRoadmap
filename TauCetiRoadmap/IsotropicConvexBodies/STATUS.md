<!--tauceti-status:v1 {"roadmap":"IsotropicConvexBodies","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 exponential decay and moments of all orders; §1.2 Borell's characterization; §1.3 Borell's lemma; §1.4 one-dimensional bounds; §1.5 density at the barycenter","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"aa75319706a4a2a575c7fc652cdf5473d2d2f5fc0c95aaa6897f8f5bd4797de6","roadmap":"IsotropicConvexBodies","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: IsotropicConvexBodies

This file documents the status of the IsotropicConvexBodies roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at the base of Layer 1. The stability of log-concave measures under products, convolution, affine images and marginals is proved, which is the main part of §1.1. Nothing in Layers 2–8 has landed, so isotropic position, the thin-shell quantities, moment measures and the three headline theorems are all still to come.

### Named results

- **Stability of log-concave measures under convolution and products.** If two measures have log-concave Haar densities, so does their [convolution](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.conv), and so does their [product](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.prod). Convolution rests on the lemma that [convolving against a Prékopa–Leindler measure preserves log-concavity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#TauCeti.LogConcave.lconvolution).
- **Marginals and affine images of log-concave measures.** Log-concave Haar densities are preserved by [pushforward along surjective linear maps](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.map_linearMap) and by [surjective affine maps](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.map_affineMap). Both rest on Tau Ceti's [Prékopa marginal theorem](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.html#TauCeti.LogConcave.lintegral_prod_right), as the README prescribes. The [first-marginal form](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity.fst) assumes that the reference measure on the factor being integrated out satisfies Prékopa–Leindler.

### Notable definitions and infrastructure

- **Measures with a log-concave density.** [`HasLogConcaveDensity`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/LogConcave.html#MeasureTheory.Measure.HasLogConcaveDensity) says that a measure is a reference measure weighted by a measurable log-concave function. Every later layer works with measures of this kind. Because the reference measure is a parameter, the same predicate also covers measures carried by subspaces, with their own Lebesgue measure.

### Roadmap coverage

Layer 1 is partial. In §1.1, stability under affine bijections, products, convolution and marginals is done. The exponential decay bound `f(x) ≤ A e^{−b‖x‖}` and moments of every order are still missing. No declarations for §§1.2–1.5 turned up in the tree index: Borell's characterization, Borell's lemma with its reverse Hölder inequalities, the one-dimensional bounds and the density at the barycenter. Layers 2–8 are untouched. A search of the tree index found nothing on isotropic position, the isotropic constant, Hensley's theorem, `thinShellVar`, `H⁻¹` norms, moment measures, the log-Laplace transform, the Bourgain–Milman inequality, or the central limit theorem for convex bodies. Some supplier material Layer 5 will need already exists in Tau Ceti: [Caffarelli's strict convexity theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/StrictConvexity.html#TauCeti.subsingleton_of_isBounded_of_smul_le_mongeAmpereMeasure) for Monge–Ampère measures, and a [localization statement about extreme points of the contact set](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MongeAmpere/StrictConvexity.html#TauCeti.eq_singleton_of_mem_extremePoints_of_smul_le_mongeAmpereMeasure). Whether these match the Dirichlet form that §5.4 asks for has not been checked here.

## The frontier

- **Exponential decay and moments (§1.1).** The roadmap still needs the tail bound for a log-concave density, constants `A, b > 0` with `f ≤ A e^{−b‖x‖}` almost everywhere, and the existence of moments of every order. Covariance, isotropic position and every thin-shell quantity depend on these.
- **The density at the barycenter (§1.5).** This is Fradelizi's inequality `f(0) ≥ e^{−n} sup f`, by the Jensen and layer-cake route the README sets out. It needs only §1.1 and is consumed by Hensley's theorem and by the existence of moment measures.
- **One-dimensional log-concave densities (§1.4).** These are the bounds `1/12 ≤ (sup g)² s² ≤ 1` and `g(0) ≥ e^{−1} sup g`. They need only §1.1.
- **Borell's characterization (§1.2) and Borell's lemma (§1.3).** The direction from a log-concave density to Borell's set inequality can use Tau Ceti's [Prékopa–Leindler property of log-concave densities](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.html#MeasureTheory.Measure.HasPrekopaLeindler.withDensity). The converse and the `ψ₁` tail bound for linear functionals are open.
- **Isotropic position (§2.1).** This needs positive definiteness of the covariance of a log-concave measure and an affine map to isotropic position that is unique up to isometry. It requires the moments from §1.1.
