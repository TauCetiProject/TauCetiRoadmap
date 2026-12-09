<!--tauceti-status:v1 {"roadmap":"ColemanIntegration","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer L0","remaining":"disc primitive L0.8, logarithm series L0.10, residue functional L0.11, logarithm branches and logarithmic primitives L0.13-L0.25, R+ identification in L0.7","state":"partial"},{"id":"Layer L1","state":"untouched"},{"id":"Layer L2","state":"untouched"},{"id":"Layer L3","state":"untouched"}],"readme_sha":"d49c580c7a931b5c9baf687cd3bf1cc81afa4de58191fc500d27e1b7036c5e9f","roadmap":"ColemanIntegration","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ColemanIntegration

This file documents the status of the ColemanIntegration roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer L0, the p-adic analysis on discs and annuli, has begun, and it is partial. Whole-disc analytic functions, exactness of differentials on annuli, the one-variable formal primitive and the rational polylogarithm series are in place. The logarithm branches and the disc primitive with a chosen base value are not. Coleman integration (L1), the polylogarithms (L2) and Coleman's formula with the regulators (L3) are untouched.

### Named results

- **The identity principle on an open disc** — over a complete ultrametric field, two functions analytic on a whole open disc that agree on a nonempty open subset of it are equal ([`TauCeti.discAnalytic.eq_of_eqOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic.eq_of_eqOn)).
- **Independence of the centre** — every point of an open disc is a centre of it, and a function is analytic on the disc about one point exactly when it is analytic about any other ([`TauCeti.comp_inclusion_mem_discAnalytic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.comp_inclusion_mem_discAnalytic_iff)). It rests on an ultrametric recentring that does not shrink the radius ([`PowerSeries.evalAt_sub_eq_evalAt_taylor_sub`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/OpenDisc/Radius.html#PowerSeries.evalAt_sub_eq_evalAt_taylor_sub)).
- **Exactness of differentials on an annulus** — a Laurent series that converges on an open set of radii has a primitive that also converges there exactly when its `t⁻¹` coefficient vanishes. This is the L0.12 criterion, stated for coefficient families ([`TauCeti.exists_laurentDerivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.exists_laurentDerivative_eq_iff)).
- **Uniqueness of primitives on an annulus** — such a primitive is unique once its constant coefficient is fixed ([`TauCeti.existsUnique_laurentDerivative_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.existsUnique_laurentDerivative_eq)).
- **The polylogarithm recursion for rational series** — `X q_k′ = q_{k−1}` in every integer weight, which is the formal shadow of `z·dLi_k/dz = Li_{k−1}` ([`TauCeti.X_mul_derivative_rationalPolylogSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Polylog.html#TauCeti.X_mul_derivative_rationalPolylogSeries)). The weight-one closed form `q_1 = −log(1 − X)` is [`TauCeti.rationalPolylogSeries_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Polylog.html#TauCeti.rationalPolylogSeries_one).

### Notable definitions and infrastructure

- [`TauCeti.discAnalytic`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic) is the algebra of functions given on a whole open disc by one power series. Its injective coefficient map is an algebra homomorphism ([`TauCeti.discAnalytic.seriesAlgHom`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic.seriesAlgHom)) that commutes with differentiation, so disc analysis reduces to coefficient computations. This is the carrier on which the disc primitive of L0.8 and the residue discs of L1 will be built.
- [`PowerSeries.primitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive.html#PowerSeries.primitive) is the one-variable normalised formal primitive over a `ℚ`-algebra. It is characterised by derivative and constant term ([`PowerSeries.eq_C_add_primitive_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive.html#PowerSeries.eq_C_add_primitive_iff)) and sends the alternating geometric series to the formal `log(1 + X)`.
- [`TauCeti.laurentPrimitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.laurentPrimitive) is the termwise primitive of a two-sided Laurent family. The annulus results above rest on it and on the matching termwise derivative, which comes with its Gauss-norm bound.

### Roadmap coverage

Layer L0 is partial. The rational series L0.F and the one-variable primitive with its derivative laws and uniqueness (L0.2–L0.4) are done. The README notes that the integer-norm bound L0.1 and the radius estimate L0.5 already exist in Tau Ceti in weaker forms, without the explicit dichotomy, the radius equality or the explicit constant. L0.7 is done except for the identification of the unit-disc ring with the Amice ring `R⁺`. L0.12 is done in coefficient form. Nothing has landed for the disc primitive L0.8, the locally-constant ambiguity L0.9, the ultrametric logarithm series L0.10, the residue functional L0.11, or the logarithm branches and logarithmic primitives L0.13–L0.25. The state of the Laurent-carrier adapters L0.A1–L0.A2 is not established here. Layers L1, L2 and L3 are untouched.

## The frontier

- **The disc primitive with a chosen base value (L0.8)**: every ingredient is now present (whole-disc functions, recentring, termwise derivatives and the formal primitive). What remains is the one-variable radius equality `R(primitive f) = R(f)` of L0.5(a) and the assembly into `existsUnique_primitive_disc`.
- **The residue on an annulus (L0.11)**: the `t⁻¹` coefficient as a linear functional, its vanishing on exact forms, and its invariance under coordinate changes `t = u(z − e)(1 + h)`. Coordinate invariance needs L0.10 and the Laurent pullback of L0.A1.
- **The logarithm series over ultrametric fields (L0.10)**: radius at least 1 and the expansion of `log(1 + u)` on the open unit disc without the `ContinuousSMul ℚ≥0` hypothesis, which fails p-adically.
- **Branches of the p-adic logarithm (L0.13–L0.19)**: `log_a` on `ℂ_p^×` and the Iwasawa logarithm, built from the supplier contract DirichletPadicLFunctions §0.6.
- **The p-adic polylogarithm series (L2.1)**: the image of `q_k` in `ℂ_p`, with radius exactly 1 and its derivative law on the open unit disc. The weight-one identity needs L0.10 and L0.15. Of L1, L2 needs only the punctured lines, and this target does not need L1 at all.
