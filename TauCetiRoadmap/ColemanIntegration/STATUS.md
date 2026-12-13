<!--tauceti-status:v1 {"roadmap":"ColemanIntegration","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer L0","remaining":"L0.5 radius equality, disc primitive L0.8, log series L0.10, residue functional L0.11, log branches and logarithmic primitives L0.13-L0.25, R+ in L0.7","state":"partial"},{"id":"Layer L1","state":"untouched"},{"id":"Layer L2","state":"untouched"},{"id":"Layer L3","state":"untouched"}],"readme_sha":"3f7e999d213b87bdc7c40c3fbbd68aded559103182b2d8cb77fa0d929d924f57","roadmap":"ColemanIntegration","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ColemanIntegration

This file documents the status of the ColemanIntegration roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer L0, the p-adic analysis on discs and annuli, has begun, and it is partial. The following are in place: whole-disc analytic functions, exactness of differentials on annuli, the formal primitive with its closed-disc counterexample, and the rational polylogarithm series. The logarithm branches, the residue functional and the disc primitive with a chosen base value have not landed. Coleman integration (L1), the polylogarithms (L2) and Coleman's formula with the regulators (L3) are untouched.

### Named results

- **The identity principle on an open disc** — over a complete ultrametric field, two functions analytic on a whole open disc that agree on a nonempty open subset of it are equal ([`TauCeti.discAnalytic.eq_of_eqOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic.eq_of_eqOn)).
- **Independence of the centre** — a function is analytic on an open disc about one of its points exactly when it is analytic about any other ([`TauCeti.comp_inclusion_mem_discAnalytic_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.comp_inclusion_mem_discAnalytic_iff)). The proof uses an ultrametric recentring that does not shrink the radius ([`PowerSeries.evalAt_sub_eq_evalAt_taylor_sub`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/OpenDisc/Radius.html#PowerSeries.evalAt_sub_eq_evalAt_taylor_sub)).
- **Exactness of differentials on an annulus** — a Laurent series that converges on an open set of radii has a convergent primitive exactly when its `t⁻¹` coefficient vanishes ([`TauCeti.exists_laurentDerivative_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.exists_laurentDerivative_eq_iff)). That primitive is [unique once its constant coefficient is fixed](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.existsUnique_laurentDerivative_eq). This is the L0.12 criterion, stated for coefficient families.
- **Termwise integration fails on the closed disc** — if `‖p‖ < 1`, some series restricted at radius 1 has no antiderivative that is restricted at radius 1, so `d` is not surjective on the Tate algebra ([`TauCeti.exists_isRestricted_not_exists_isRestricted_derivative_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive/Restricted.html#TauCeti.exists_isRestricted_not_exists_isRestricted_derivative_eq)). It is proved over any nontrivial normed commutative ring, with the witness `Σ p^k X^(p^k − 1)`.
- **The polylogarithm recursion for rational series** — `X q_k′ = q_{k−1}` in every integer weight, the formal shadow of `z·dLi_k/dz = Li_{k−1}` ([`TauCeti.X_mul_derivative_rationalPolylogSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Polylog.html#TauCeti.X_mul_derivative_rationalPolylogSeries)).

### Notable definitions and infrastructure

- [`TauCeti.discAnalytic`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/DiscAnalytic.html#TauCeti.discAnalytic) is the algebra of functions given on a whole open disc by one power series. Its injective coefficient map commutes with differentiation, so disc analysis reduces to computing with coefficients. The disc primitive of L0.8 and the residue discs of L1 will be built on it.
- [`PowerSeries.primitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive.html#PowerSeries.primitive) is the normalised formal primitive over a `ℚ`-algebra. It is characterised by its derivative and constant term ([`PowerSeries.eq_C_add_primitive_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive.html#PowerSeries.eq_C_add_primitive_iff)), which is what lets the closed-disc counterexample rule out every antiderivative, not just this one.
- [`TauCeti.laurentPrimitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/Robba/Primitive.html#TauCeti.laurentPrimitive) is the termwise primitive of a two-sided Laurent family. The annulus results above rest on it.

### Roadmap coverage

Layer L0 is partial. The following are done:

- the rational series L0.F;
- the formal primitive with its derivative laws and uniqueness (L0.2–L0.4);
- the closed-disc counterexample L0.6, except that the stated divergence at `X = 1` is not established here.

L0.7 is done except for the identification with the Amice ring `R⁺`, and L0.12 is done in coefficient form. The README records that the integer-norm bound L0.1 and the radius estimate L0.5 exist only in weaker forms: L0.1 lacks the dichotomy and the value of `s`, and L0.5 lacks the radius equality and the explicit constant. Nothing has landed for:

- the disc primitive L0.8;
- the locally constant ambiguity L0.9;
- the ultrametric logarithm series L0.10;
- the residue functional L0.11;
- the logarithm branches and logarithmic primitives L0.13–L0.25.

The state of the Laurent-carrier adapters L0.A1–L0.A2 is not established here. Layers L1, L2 and L3 are untouched.

## The frontier

- **The radius equality and the disc primitive (L0.5(a), L0.8)**: the remaining step for L0.5(a) is `R(primitive f) = R(f)`. With it, assembling `existsUnique_primitive_disc` needs nothing further, since recentring, termwise derivatives and the formal primitive are all in place.
- **The logarithm series over ultrametric fields (L0.10)**: radius at least 1 and the expansion of `log(1 + u)` on the open unit disc without the `ContinuousSMul ℚ≥0` hypothesis, which fails p-adically.
- **The residue on an annulus (L0.11)**: the `t⁻¹` coefficient as a linear functional, its vanishing on exact forms, and its invariance under coordinate changes. Coordinate invariance needs L0.10 and the Laurent pullback of L0.A1.
- **Branches of the p-adic logarithm (L0.13–L0.19)**: `log_a` on `ℂ_p^×` and the Iwasawa logarithm, built from the supplier contract DirichletPadicLFunctions §0.6.
- **The p-adic polylogarithm series (L2.1)**: the image of `q_k` in `ℂ_p`, with radius exactly 1 and its derivative law on the open unit disc. This target does not need L1. The weight-one identity needs L0.10 and L0.15.
