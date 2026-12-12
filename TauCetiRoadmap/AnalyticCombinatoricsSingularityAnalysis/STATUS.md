<!--tauceti-status:v1 {"roadmap":"AnalyticCombinatoricsSingularityAnalysis","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"full expansion of [z^n](1-z)^(-alpha) with polynomial coefficients e_k, and the logarithmic scale","state":"untouched"},{"id":"Layer 3","remaining":"big-O, little-o and equivalence transfer on Delta-domains; several dominant singularities","state":"untouched"},{"id":"Layer 4","remaining":"singular differentiation and integration on Delta-domains; needs only Layer 1","state":"untouched"},{"id":"Layer 5","remaining":"Pringsheim's theorem, the Daffodil lemma, and the square-root singularity of tree functions","state":"untouched"},{"id":"Layer 6","remaining":"Hayman's quantities a(r), b(r), the admissibility predicate, the coefficient theorem, products and exp of polynomials","state":"untouched"}],"readme_sha":"a8d23a28532c8e7890a9fe4f8fbbde1ed4e5a869806edf7f1b3828064ce9d9bc","roadmap":"AnalyticCombinatoricsSingularityAnalysis","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: AnalyticCombinatoricsSingularityAnalysis

This file documents the status of the AnalyticCombinatoricsSingularityAnalysis roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: Δ-domains are defined, together with the geometry that the contour arguments rely on. Nothing has landed yet for the standard scale, the transfer theorems, singular differentiation and integration, Pringsheim's theorem and tree functions, or Hayman's method (Layers 2–6).

### Named results

- **The basic geometry of Δ-domains** — for `0 ≤ φ ≤ π/2` and `R ≥ 1`, the domain `Δ(φ, R)` is open, star-shaped about `0`, contains the open unit disc and has the singularity `1` in its closure, exactly as Layer 1 asks ([`deltaDomain_basic`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.deltaDomain_basic)).
- **Rescaling to the unit singularity** — for `ζ ≠ 0`, `ζ w` lies in the Δ-domain at `ζ` exactly when `w` lies in `Δ(φ, R)`, so a function near a singularity at `ζ` can be moved to one near `1` ([`mul_mem_deltaDomainAt_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.mul_mem_deltaDomainAt_iff)).

### Notable definitions and infrastructure

- **The Δ-domain** `Δ(φ, R)`: the disc of radius `R` with the closed sector `{1 + w | |arg w| ≤ φ}` removed, following Flajolet–Sedgewick's Definition VI.1. Every transfer theorem in Layer 3 and every closure result in Layer 4 is stated on this domain ([`deltaDomain`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.deltaDomain)).
- **The Δ-domain at a point** `ζ`: the preimage of `Δ(φ, R)` under `z ↦ z/ζ`. This is the form needed for a dominant singularity `ρ ≠ 1` and for several singularities on one circle ([`deltaDomainAt`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.deltaDomainAt)).
- **Membership as a cone inequality**: for `0 ≤ φ ≤ π`, `z ∈ Δ(φ, R)` exactly when `z − 1` lies outside a closed convex cone. Openness and star-shape then reduce to continuity and convexity ([`mem_deltaDomain_iff_re_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/SingularityAnalysis/DeltaDomain.html#TauCeti.mem_deltaDomain_iff_re_lt)).

### Roadmap coverage

Layer 1 is done. Its two definitions and its basic-geometry headline are proved, along with the degenerate cases the README's checks single out: the domain is empty for `φ ≥ π`, is everything at `ζ = 0`, and is a punctured disc that fails to be star-shaped for `φ < 0`. Layers 2 through 6 are untouched. This covers the coefficient expansions of `(1 − z)^(−α) λ(z)^β`, the big-O, little-o and equivalence transfers, singular differentiation and integration, Pringsheim's theorem, the Daffodil lemma, tree functions and Hayman admissibility.

## The frontier

- **The standard scale (Layer 2)** — the full expansion of `[zⁿ](1 − z)^(−α)` with the explicit polynomial coefficients `eₖ(α)`, then the logarithmic scale. Layer 2 does not use Layer 1. Its route depends on the Euler–Maclaurin power-sum expansions owned by the AsymptoticExpansions roadmap.
- **Big-O and little-o transfer (Layer 3)** — Cauchy's formula on the Hankel-type contour inside a Δ-domain. This needs Layer 2 and Tau Ceti's Cauchy integral formula on star-shaped domains, a hypothesis the star-shape half of Layer 1 now supplies.
- **Singular differentiation and integration (Layer 4)** — Layer 4 depends only on Layer 1 and Mathlib's Cauchy estimates and interval integrals, so it can begin right away.
- **Pringsheim's theorem and the Daffodil lemma (Layer 5.1)** — elementary statements about nonnegative coefficients. They do not depend on the contour machinery, and Hayman's method in Layer 6 needs only them.
- **Hayman admissibility (Layer 6)** — the saddle-point quantities `a(r)` and `b(r)`, the admissibility predicate and the coefficient theorem. Nothing has started; the Daffodil lemma is the only internal prerequisite.
