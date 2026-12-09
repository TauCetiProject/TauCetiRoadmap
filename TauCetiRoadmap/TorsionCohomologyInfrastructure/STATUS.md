<!--tauceti-status:v1 {"roadmap":"TorsionCohomologyInfrastructure","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral formal models, boundary ideals and boundary traces on affinoid covers","state":"untouched"},{"id":"Layer 2a","remaining":"the ordinary colimit description of the perfectoid boundary ideal modulo p^m","state":"untouched"},{"id":"Layer 1","remaining":"period lattice transport and approximation of bounded sections by classical cusp forms","state":"untouched"},{"id":"Layer 2","remaining":"perfectoid compact-support comparison, cohomological dimension bounds and Hecke continuity","state":"untouched"},{"id":"Layer 3a","remaining":"finite-weight factorisation, homogeneous decomposition, weighted unit law, weighted determinant factors, Laurent coefficient ideal","state":"partial"},{"id":"Layer 3b","remaining":"boundary Satake polynomials through the Levi interior determinant","state":"untouched"},{"id":"Layer 4","remaining":"boundary filtration and induction, the finite torsion determinant theorem, integral transport and checks","state":"untouched"}],"readme_sha":"e98e95cd6d51ce6dd48622e05d31b924e8f96e73709c3eaebbc1c6a592c54ab3","roadmap":"TorsionCohomologyInfrastructure","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: TorsionCohomologyInfrastructure

This file documents the status of the TorsionCohomologyInfrastructure roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap aims at Scholze's Theorem 5.4.1, which attaches Galois determinants to Hecke eigensystems in torsion cohomology, up to a nilpotent ideal. So far only its opening algebra has landed: the twisted polynomial product and its separation theorem (Layer 3a, §§3a.1–3a.2). The rest of Layer 3a is open. No work has been recorded against the geometric layers (0, 2a, 1, 2) or the arithmetic layers (3b, 4).

### Named results

- **Twisted-product separation** — over any commutative ring, polynomials `P`, `Q` of degree at most `n` with constant term `1` are determined by `P·Q` together with the twisted product `P(u⁻¹X)·Q(uX)`, provided (in the roadmap's formulation) each `1 − u^{2j}` for `1 ≤ j ≤ n` is a unit. This abstracts the step in Scholze's Lemma 5.3.4 that separates a Levi factor from its dual. [`Polynomial.eq_and_eq_of_mul_eq_of_weightedProduct_eq`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.eq_and_eq_of_mul_eq_of_weightedProduct_eq)

### Notable definitions and infrastructure

- **The twisted polynomial product** — `P(u⁻¹X)·Q(uX)`, built by substitution through polynomial composition with no new polynomial type. It is the ordinary product at `u = 1`, commutes with every change of coefficient ring, and has an explicit coefficient formula. This is what lets opposite character weights be compared coefficient by coefficient. [`Polynomial.weightedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.weightedProduct), [`Polynomial.coeff_weightedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/WeightedProduct.html#Polynomial.coeff_weightedProduct)

### Roadmap coverage

Layer 3a (weighted-determinant algebra) is partial. §3a.1 (the twisted product) and §3a.2 (separation) are done. Still open: §3a.3 (finite-weight factorisation of power series), §3a.4 (homogeneous decomposition of multiplicative laws), §3a.5 (the weighted unit law), §3a.6 (weighted determinant factors) and §3a.7 (the Laurent coefficient-ideal bound). The supplied evidence records nothing for Layers 0, 2a, 1 and 2 (integral models and boundary ideals, the boundary-ideal colimit, approximation by classical cusp forms, and the perfectoid cohomology comparison). The same holds for Layers 3b and 4 (Levi realisation on the Siegel boundary and final assembly), which this report treats as untouched.

## The frontier

- **Finite-weight factorisation (§3a.3)** — uniqueness and polynomiality of factorisations `∏_m Q_m(T^mX)` over a finite set of distinct weights. This is pure power-series and Laurent-polynomial algebra and depends on nothing else in the roadmap. §§3a.5–3a.6 rest on it.
- **Laurent coefficient-ideal bound (§3a.7)** — if `I^N = 0` in `R[T^{±1}]`, the ideal of Laurent coefficients of the substitution-stable part also has `N`-th power zero. This is independent of §§3a.3–3a.6. Its stated prerequisite is a nilpotence lemma from IntegralHeckeAndGaloisDeterminants Layer 5.
- **Homogeneous decomposition (§3a.4)** — splitting the coefficient ring of a multiplicative group-algebra law by idempotents so that the law is homogeneous on each factor. It needs the polynomial-law determinants of IntegralHeckeAndGaloisDeterminants Layer 0.
- **Weighted determinant factors (§§3a.5–3a.6)** — the layer's main theorem. A weight-factored determinant of `G × ℤ` yields a unique determinant of `G` for each weight. It needs §§3a.3–3a.4.
- **Geometric layers (Layer 0 onward)** — the integral formal models and boundary ideals of Layer 0 come first in the geometric build. They rest on supplier roadmaps (PerfectoidShimuraVarieties, AdicSpacesPartIII and others), whose state this report does not assess.
