<!--tauceti-status:v1 {"roadmap":"KleinianGroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the half-space congruence with ModelGeometry.hyperbolic","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"stabilizer of ∞, the named Eisenstein field and groups, and the two Bianchi domains","state":"partial"},{"id":"Layer 4","remaining":"Bianchi domain volumes, the two manifold volumes and Humbert's formula","state":"partial"},{"id":"Layer 5","remaining":"the explicit members 20·G and 21·√3·L(2, χ₋₃), and the quotient-manifold theorem of §5.2","state":"partial"}],"readme_sha":"e6c31b0a10df5fa2688c1325fa784a174598b95adcb607223b4ff3c11bcd627a","roadmap":"KleinianGroups","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: KleinianGroups

This file documents the status of the KleinianGroups roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory of Layers 1 and 2 is done, and Layer 0 lacks only the half-space congruence. The arithmetic and analytic inputs to the explicit volumes are now largely in place: the indices 60 and 168, the log-sine integrals and the zeta factorizations. The Bianchi domains are still missing, though, so no covolume has been computed, and Humbert's formula has not begun. Layer 5 has its set of volumes and the statement of Thurston's question, but no explicit member.

### Named results

- **Dirichlet domains are fundamental domains** — for a discrete subgroup of PSL(2, ℂ) and a centre in ℍ³ with trivial stabilizer, the Dirichlet domain is a measurable fundamental domain, and such a centre always exists ([`isFundamentalDomain_dirichletDomain_kleinian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/DirichletDomain.html#Subgroup.isFundamentalDomain_dirichletDomain_kleinian)).
- **Torsion-free congruence subgroups are Kleinian** — for an imaginary quadratic field, Γ(I) is a torsion-free Kleinian group when the level contains neither 2 nor 3 ([`isTorsionFreeKleinian_bianchiGamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Kleinian.html#TauCeti.isTorsionFreeKleinian_bianchiGamma)).
- **The index of a principal congruence subgroup** — [Γ : Γ(I)] is the order of SL(2, 𝒪_F/I) modulo ±1 ([`relIndex_bianchiGamma_bianchi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Index.html#TauCeti.relIndex_bianchiGamma_bianchi)). In particular Γ(2 + i) and Γ(3 + ω) have indices [60](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Index.html#TauCeti.relIndex_bianchiGamma_span_two_add_bianchi) and [168](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Index.html#TauCeti.relIndex_bianchiGamma_span_three_add_bianchi).
- **The log-sine integrals** — Lobachevsky's function takes the values Λ(π/4) = G/2, Λ(π/3) = √3·L(2, χ₋₃)/4 and Λ(π/6) = 3√3·L(2, χ₋₃)/8 ([`lobachevsky_pi_div_four`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Polylogarithm/LogSine.html#TauCeti.Polylog.lobachevsky_pi_div_four)).
- **The Dedekind zeta value of ℚ(i)** — ζ_{ℚ(i)}(2) = ζ(2)·G, with its analogue ζ(2)·L(2, χ₋₃) for ℚ(√−3) ([`dedekindZeta_two_eq_riemannZeta_two_mul_catalanConstant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Four/DedekindZeta.html#TauCeti.NumberField.dedekindZeta_two_eq_riemannZeta_two_mul_catalanConstant)).

### Notable definitions and infrastructure

- **Cofinite Kleinian groups** ([`IsCofiniteKleinian`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Covolume.html#Subgroup.IsCofiniteKleinian)) — discrete groups of finite covolume. Commensurable groups have [covolumes in rational ratio](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/FundamentalDomain.html#Subgroup.Commensurable.exists_rat_covolume_toReal_eq_mul), and this is the index law through which every manifold volume in §4.4 will come.
- **Bianchi groups and their congruence subgroups** ([`bianchi`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Basic.html#TauCeti.bianchi), [`bianchiGamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Bianchi/Basic.html#TauCeti.bianchiGamma)) — the images of SL(2, 𝒪_F) and its reduction kernels in PSL(2, ℂ). They come with discreteness, normality and surjective reduction, which together give the index computations.
- **The set of hyperbolic volumes** ([`hyperbolicVolumes`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Volumes.html#TauCeti.hyperbolicVolumes)) — defined by witnessing torsion-free cofinite Kleinian groups and closed under finite covers. [Thurston's twenty-third question](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Volumes.html#TauCeti.ThurstonQuestion23) is stated against it, and nothing is proved about the question, as the roadmap intends.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 0** is done except for the half-space congruence with `ModelGeometry.hyperbolic`. No isometry induced by a linear isometry between two half-spaces has been found in the tree.
- **Layer 3** is partial.
  - §§3.2–3.3 are done.
  - §3.1 now has its index formula but still lacks the stabilizer of ∞.
  - §3.4 has the Gaussian field and the indices 60 and 168, which are stated over the cyclotomic fields. It does not have the named Eisenstein field, its embedding, or the named groups.
  - §3.5 has not begun.
- **Layer 4** is partial.
  - §§4.1, 4.2 and 4.5 are done.
  - §4.3 has its one-variable integrals, ∫ log(1 − 1/(4 cos² θ)) up to π/4 and π/6, but not the domain volumes they are meant to compute.
  - §§4.4 and 4.6 have not begun.
- **Layer 5** is partial.
  - §5.1 is done except for the two explicit members 20·G and 21·√3·L(2, χ₋₃).
  - §5.3 is stated.
  - §5.2, the quotient manifold, has not begun.

## The frontier

- **The Bianchi domains (§3.5)** — the Gaussian and Eisenstein regions above the unit sphere, with their fundamental-domain proofs. This is now the main blocker: it unlocks §4.3, §4.4 and the explicit members of §5.1.
- **The domain volumes (§4.3)** — the remaining step is reducing the hyperbolic volume over each floor to the angular integral by polar coordinates. The integral itself is already evaluated.
- **The two manifold volumes (§4.4)** — 20·G and 21·√3·L(2, χ₋₃). Both indices and the covolume index law are in place, so only §4.3 is missing. They then give the first explicit members of the volume set.
- **Named fields and the stabilizer of ∞ (§§3.1, 3.4)** — the Eisenstein field with ω and its embedding, the named groups at levels 2 + i and 3 + ω, and the stabilizer of ∞ acting by w ↦ u²w + b. The stabilizer also feeds the covering lemma of §3.5.
- **The half-space congruence (§0.2)** — this identifies ℍ³ with `ModelGeometry.hyperbolic` and is needed for the quotient manifold of §5.2. Humbert's formula (§4.6) stays further off, since it waits on Tamagawa-number inputs from other roadmaps.
