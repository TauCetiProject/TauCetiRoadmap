<!--tauceti-status:v1 {"roadmap":"KleinianGroups","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the half-space congruence with ModelGeometry.hyperbolic","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Eisenstein domain, the named Eisenstein field and groups, and the stabilizer of ∞","state":"partial"},{"id":"Layer 4","remaining":"the Eisenstein domain volume, the covolume 21·√3·L(2, χ₋₃) of Γ(3 + ω), and Humbert's formula","state":"partial"},{"id":"Layer 5","remaining":"the explicit members 20·G and 21·√3·L(2, χ₋₃), and the quotient-manifold theorem of §5.2","state":"partial"}],"readme_sha":"e6c31b0a10df5fa2688c1325fa784a174598b95adcb607223b4ff3c11bcd627a","roadmap":"KleinianGroups","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: KleinianGroups

This file documents the status of the KleinianGroups roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done, and Layer 0 lacks only the half-space congruence. The Gaussian half of the explicit volumes is now complete: the Gaussian Bianchi domain is a fundamental domain, the Picard group has covolume G/3, and Γ(2 + i) has covolume 20·G. The Eisenstein half has no domain and so no volumes yet. Humbert's formula and the quotient-manifold theorem have not begun.

### Named results

- **The covolume of the Picard group** — PSL(2, ℤ[i]) has covolume G/3, where G is Catalan's constant. The proof shows that the region above the unit hemisphere over the half-square is a fundamental domain and integrates over it ([`covolume_bianchi_of_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Covolume.html#TauCeti.covolume_bianchi_of_four)).
- **The covolume of Γ(2 + i)** — the principal congruence subgroup of level 2 + i has covolume 20·G, by the index 60 and the index law ([`covolume_bianchiGamma_span_two_add`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Covolume.html#TauCeti.covolume_bianchiGamma_span_two_add)).
- **Torsion-free congruence subgroups are Kleinian** — for an imaginary quadratic field, Γ(I) is a torsion-free Kleinian group when the level contains neither 2 nor 3 ([`isTorsionFreeKleinian_bianchiGamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Kleinian.html#TauCeti.isTorsionFreeKleinian_bianchiGamma)).
- **Dirichlet domains are fundamental domains** — for a discrete subgroup of PSL(2, ℂ) and a centre with trivial stabilizer, the Dirichlet domain is a measurable fundamental domain, and such a centre always exists ([`isFundamentalDomain_dirichletDomain_kleinian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/DirichletDomain.html#Subgroup.isFundamentalDomain_dirichletDomain_kleinian)).
- **The log-sine integrals** — Lobachevsky's function takes the values Λ(π/4) = G/2, Λ(π/3) = √3·L(2, χ₋₃)/4 and Λ(π/6) = 3√3·L(2, χ₋₃)/8 ([`lobachevsky_pi_div_four`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/LogSine.html#TauCeti.Polylog.lobachevsky_pi_div_four)).

### Notable definitions and infrastructure

- **The Gaussian domain** ([`gaussianDomain`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/GaussianDomain.html#TauCeti.UpperHalfSpace.gaussianDomain)) — the first explicit Bianchi domain. The height lemmas behind its covering and disjointness proofs hold over any field with one infinite place: every orbit [attains its maximal height](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Height.html#TauCeti.UpperHalfSpace.exists_max_height_bianchi), and elements with c ≠ 0 lower it. This leaves the Eisenstein domain with mostly field-specific work.
- **Cofinite Kleinian groups** ([`IsCofiniteKleinian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Covolume.html#Subgroup.IsCofiniteKleinian)) — discrete groups of finite covolume. Commensurable groups have [covolumes in rational ratio](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/FundamentalDomain.html#Subgroup.Commensurable.exists_rat_covolume_toReal_eq_mul), which is the index law behind 20·G.
- **The set of hyperbolic volumes** ([`hyperbolicVolumes`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Volumes.html#TauCeti.hyperbolicVolumes)) — defined through torsion-free cofinite Kleinian groups and closed under finite covers. [Thurston's twenty-third question](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Volumes.html#TauCeti.ThurstonQuestion23) is stated against it, and, as the roadmap intends, nothing is proved about the question.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 0** is done except for the half-space congruence with `ModelGeometry.hyperbolic`. No such congruence has been found in the tree.
- **Layer 3** is partial.
  - §§3.2–3.3 are done.
  - §3.5 is half done: the Gaussian domain is a fundamental domain, and the Eisenstein domain is missing.
  - §3.1 has the index formula and the action of upper triangular elements, but it does not state the stabilizer of ∞ as a subgroup.
  - §3.4 has the Gaussian field and the indices 60 and 168, stated over the cyclotomic fields. It lacks the named Eisenstein field, its embedding and the named groups.
- **Layer 4** is partial.
  - §§4.1, 4.2 and 4.5 are done.
  - §§4.3 and 4.4 are done for ℚ(i) and missing for ℚ(ω).
  - §4.6, Humbert's formula, has not begun.
- **Layer 5** is partial.
  - §5.1 has the set and its closure properties, but neither explicit member is stated.
  - §5.3 is stated.
  - §5.2 has not begun.

## The frontier

- **The Eisenstein domain (§3.5)** — the rhombus floor of area 1/(2√3) with the region above it, and its proof as a fundamental domain. The general height lemmas are in place, so what remains is the field-specific part: moving points over the floor using units whose squares are cube roots of unity, the Voronoi property, and the null frontier.
- **The Eisenstein volumes (§§4.3–4.4)** — √3·L(2, χ₋₃)/8 and 21·√3·L(2, χ₋₃). The [angular integral](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/LogSine.html#TauCeti.Polylog.integral_log_one_sub_inv_four_mul_cos_sq) and the index 168 are already proved, so only the domain is missing.
- **Explicit members of the volume set (§5.1)** — 20·G should now follow from the torsion-freeness of Γ(2 + i) and its covolume, but it has not been stated. 21·√3·L(2, χ₋₃) waits on the Eisenstein volumes.
- **Named fields, groups and the stabilizer of ∞ (§§3.1, 3.4)** — the Eisenstein field with ω and its embedding, the named groups at levels 2 + i and 3 + ω, and the stabilizer of ∞ acting by w ↦ u²w + b.
- **The half-space congruence and the quotient manifold (§§0.2, 5.2)** — the congruence is needed to make ℍ³/Γ a finite-volume hyperbolic manifold. Humbert's formula (§4.6) is further off. The Gaussian covolume that fixes its archimedean constant is now available, but the formula still waits on Tamagawa-number inputs from other roadmaps.
