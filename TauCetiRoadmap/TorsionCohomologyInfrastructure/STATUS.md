<!--tauceti-status:v1 {"roadmap":"TorsionCohomologyInfrastructure","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral formal models, boundary ideals and boundary traces on affinoid covers","state":"untouched"},{"id":"Layer 2a","remaining":"the ordinary colimit description of the perfectoid boundary ideal modulo p^m","state":"untouched"},{"id":"Layer 1","remaining":"period lattice transport and approximation of bounded sections by classical cusp forms","state":"untouched"},{"id":"Layer 2","remaining":"perfectoid compact-support comparison, cohomological dimension bounds and Hecke continuity","state":"untouched"},{"id":"Layer 3a","remaining":"homogeneous decomposition (3a.4), weighted unit law (3a.5), weighted determinant factors (3a.6), Laurent coefficient-ideal bound (3a.7)","state":"partial"},{"id":"Layer 3b","remaining":"boundary Satake polynomials through the Levi interior determinant","state":"untouched"},{"id":"Layer 4","remaining":"boundary filtration and induction, the finite torsion determinant theorem, integral transport and checks","state":"untouched"}],"readme_sha":"076f468f3cd9168fb9d8fc799c3c15a9e432f3527cc64f2cc05cbc010ec15089","roadmap":"TorsionCohomologyInfrastructure","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: TorsionCohomologyInfrastructure

This file documents the status of the TorsionCohomologyInfrastructure roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap aims at Scholze's Theorem 5.4.1, which attaches Galois determinants to Hecke eigensystems in torsion cohomology up to a nilpotent ideal. So far only the opening of its pure-algebra layer has landed: the twisted product with its separation theorem, and finite-weight factorisation of power series (Layer 3a, §§3a.1–3a.3). The rest of Layer 3a is open. Nothing has landed for the geometric layers (0, 2a, 1, 2) or the arithmetic layers (3b, 4).

### Named results

- **Twisted-product separation**: over any commutative ring, polynomials `P`, `Q` of degree at most `n` with constant term `1` are determined by `P·Q` together with the twisted product `P(u⁻¹X)·Q(uX)`, provided each `1 − u^{2j}` for `1 ≤ j ≤ n` is a unit. This is the abstract form of the step in Scholze's Lemma 5.3.4 that separates a Levi factor from its dual. [`Polynomial.eq_and_eq_of_mul_eq_of_weightedProduct_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.eq_and_eq_of_mul_eq_of_weightedProduct_eq)
- **Uniqueness of finite-weight factorisations**: over a finite set of distinct integer weights, a product `∏ Q_m(T^mX)` of power series with constant term `1` determines each factor `Q_m` (the first half of Scholze's Lemma 5.3.10). [`PowerSeries.eq_of_prod_weightSubst_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WeightSubst.html#PowerSeries.eq_of_prod_weightSubst_eq)
- **Polynomiality of finite-weight factorisations**: if such a product is a polynomial in `X` with Laurent coefficients, then every factor is a polynomial (the second half of Lemma 5.3.10). [`PowerSeries.exists_coe_eq_of_coe_eq_prod_weightSubst`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WeightSubst.html#PowerSeries.exists_coe_eq_of_coe_eq_prod_weightSubst)

### Notable definitions and infrastructure

- **The twisted polynomial product**: `P(u⁻¹X)·Q(uX)`, built by substitution through polynomial composition, so no new polynomial type is needed. It equals the ordinary product at `u = 1`, commutes with change of coefficient ring, and has an explicit coefficient formula, which lets opposite character weights be compared coefficient by coefficient. [`Polynomial.weightedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.weightedProduct)
- **The weight-`m` substitution**: `F ↦ F(T^mX)`, which reads the coefficients of a power series as constant Laurent polynomials and replaces `X` by `T^mX`. Shifting all weights at once, the slope bound on coefficients and naturality in the coefficient ring are the tools that the weighted unit law of §3a.5 will reuse. [`PowerSeries.weightSubst`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/WeightSubst.html#PowerSeries.weightSubst)

### Roadmap coverage

Layer 3a (weighted-determinant algebra) is partial. §3a.1 (the twisted product), §3a.2 (separation) and §3a.3 (finite-weight factorisation) are done. Searches of the current tree turn up nothing for §3a.4 (homogeneous decomposition of multiplicative laws), §3a.5 (the weighted unit law), §3a.6 (weighted determinant factors) or §3a.7 (the Laurent coefficient-ideal bound). Layers 0, 2a, 1 and 2 (integral models and boundary ideals, the boundary-ideal colimit, approximation by classical cusp forms, the perfectoid compact-support comparison and Hecke continuity) are untouched, and so are Layers 3b and 4 (Levi realisation on the Siegel boundary, and final assembly with its checks). The tree index has no declarations realising their targets.

## The frontier

- **Laurent coefficient-ideal bound (§3a.7)**: if `I^N = 0` in `R[T^{±1}]`, then the ideal of Laurent coefficients of the substitution-stable part of `I` also has `N`-th power zero. It is independent of the rest of Layer 3a. The roadmap names a nilpotence lemma from IntegralHeckeAndGaloisDeterminants Layer 5 as a prerequisite.
- **Homogeneous decomposition (§3a.4)**: splitting the coefficient ring of a multiplicative group-algebra law by idempotents so that the law is homogeneous on each factor. It needs the polynomial-law determinants of IntegralHeckeAndGaloisDeterminants Layer 0.
- **The weighted unit law (§3a.5)**: the multiplicative maps `D_0^{(m)}` extracted from a weight-factored determinant of `G × ℤ`. Its uniqueness input, §3a.3, is now in place. It also needs Amitsur's formula and the multiplicative laws of IntegralHeckeAndGaloisDeterminants Layer 0.
- **Weighted determinant factors (§3a.6)**: the main theorem of the layer, giving a unique determinant of `G` for each weight. It needs §§3a.4–3a.5.
- **Integral models and boundary ideals (Layer 0)**: the first step of the geometric build. It rests on supplier roadmaps (PerfectoidShimuraVarieties, AdicSpacesPartIII and others), whose state this report does not assess.
