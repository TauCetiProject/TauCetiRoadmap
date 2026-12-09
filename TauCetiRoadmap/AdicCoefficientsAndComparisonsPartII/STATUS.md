<!--tauceti-status:v1 {"roadmap":"AdicCoefficientsAndComparisonsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer PA.0","remaining":"pseudo-projectivity, flattening, Chow's lemma, snc supports, universal P-resolvability and its dimension 1-3 cases; normalization example and empty-alteration converse","state":"partial"},{"id":"Layer PA.1","state":"untouched"},{"id":"Layer PA.2","state":"untouched"},{"id":"Layer PA.3","state":"untouched"},{"id":"Layer PA.4","state":"untouched"},{"id":"Layer PA.5","state":"untouched"},{"id":"Layer PA.6","state":"untouched"}],"readme_sha":"b396147ce03c9fc5187c5cb3c6470ed4ca5bd209d7702a604a5fe2c1414430fc","roadmap":"AdicCoefficientsAndComparisonsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AdicCoefficientsAndComparisonsPartII

This file documents the status of the AdicCoefficientsAndComparisonsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work so far is limited to the definitional base of Layer PA.0. Residue characteristics, maximal domination, noetherian alterations, and P-, ℓ′- and separable alterations are in place. Pseudo-projectivity, flattening, Chow's lemma, snc supports and universal resolvability have not been started, and neither has any of Layers PA.1–PA.6. No work has begun on the main theorems (Temkin's theorem, Gabber's prime-to-ℓ theorem, the odd-degree theorem).

### Named results

- **Finiteness of lost residue characteristics** — for a dominant morphism of finite type to a noetherian scheme S, all but finitely many residue characteristics of S remain residue characteristics of the source ([`finite_residueChars_diff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/ResidueCharacteristics.html#AlgebraicGeometry.Scheme.Hom.finite_residueChars_diff)).
- **Krull's principal ideal theorem on a scheme** — a generic point of an irreducible component of the zero locus of a global function on a locally noetherian scheme has coheight at most one ([`coheight_le_one_of_maximal_mem_zeroLocus`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/ZeroLocusComponents.html#TauCeti.AlgebraicGeometry.Scheme.coheight_le_one_of_maximal_mem_zeroLocus)).
- **Comparison with integral alterations** — from an irreducible source, a noetherian alteration is the same thing as an alteration in the integral sense, so this roadmap's alterations extend those of SchemeAndStackFoundations ([`isNoetherianAlteration_iff_isAlteration`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/NoetherianAlteration.html#AlgebraicGeometry.Scheme.Hom.isNoetherianAlteration_iff_isAlteration)).
- **Spreading out generic finiteness** — a proper morphism is finite over the generic points of its target exactly when it is finite over some open set containing all of them ([`isFiniteOverGenericPoints_iff_exists_isFinite_morphismRestrict`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/NoetherianAlteration.html#AlgebraicGeometry.Scheme.Hom.isFiniteOverGenericPoints_iff_exists_isFinite_morphismRestrict)).
- **Maximal domination as density of the generic fibre** — over a locally noetherian target, a morphism sends generic points of components to generic points of components exactly when its base change to the scheme of generic points is dominant ([`isMaximallyDominating_iff_isDominant_pullback_fst_fromGenericPointScheme_of_isLocallyNoetherian`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/MaximallyDominating.html#AlgebraicGeometry.Scheme.Hom.isMaximallyDominating_iff_isDominant_pullback_fst_fromGenericPointScheme_of_isLocallyNoetherian)).

### Notable definitions and infrastructure

- **P-alterations** ([`IsPAlteration`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/PAlteration.html#AlgebraicGeometry.Scheme.Hom.IsPAlteration)) — the degree-controlled alterations that every later statement is phrased in. They are stable under composition and under enlarging P. The ℓ′- and ∅-cases have their own characterisations, and [separable alterations](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/PAlteration.html#AlgebraicGeometry.Scheme.Hom.IsSeparableAlteration) sit alongside them.
- **Residue characteristics** ([`residueChars`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/ResidueCharacteristics.html#AlgebraicGeometry.Scheme.residueChars)) — the set char(X) of primes not invertible on X, which fixes the admissible degrees in Temkin's theorem. It comes with the unit characterisation, invariance under surjections and the roadmap's Spec ℤ, ℚ and ℤ₍₂₎ examples.
- **The scheme of generic points** ([`genericPointScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/GenericPoint/Coproduct.html#AlgebraicGeometry.Scheme.genericPointScheme)) — the disjoint union of the residue fields at component-generic points. It is the base over which generic finiteness and maximal domination are defined for reducible schemes.

### Roadmap coverage

PA.0 is partial. §§0.1–0.2 (residue characteristics and maximal domination) are done. §§0.3–0.4 (alterations, P-, ℓ′- and separable alterations) are done apart from a few listed facts: the two example alterations of 0.3, the normalization of S_red for quasi-excellent S and the map X_red → X, are not established here, and of the integral equivalence "∅-alteration ⇔ modification" only the direction from modifications has landed. §§0.5–0.12 have not been started: pseudo-projectivity, flattening, non-separated Chow, snc supports, universal P-resolvability and resolvability in dimensions one to three. PA.1 through PA.6 are untouched: Riemann–Zariski spaces, tame distillation, log regular pairs, stable modification of relative curves, and the final prime-to-degree desingularization.

## The frontier

- **Closing out §§0.3–0.4** — prove that a ∅-alteration of integral schemes is a modification, and that X_red → X and, for quasi-excellent S, the normalization of S_red are alterations. All the required predicates are already in place.
- **Pseudo-projective morphisms (§0.5)** — the definition by factorisation through a local isomorphism followed by a projective map, together with the comparisons with quasi-projective and projective morphisms. The roadmap's proof route goes through Zariski's main theorem, and this section is the entry point to Chow's lemma (§0.7).
- **Strict normal crossings supports (§0.8)** — wrap the strict normal crossings divisors of SchemeAndStackFoundations §4.17 as closed supports that may be empty. Universal resolvability (§0.9) needs both this and the P-alterations that have already landed.
- **Universal P-resolvability and dimension ≤ 1 (§§0.9–0.10)** — the definition, its monotonicity in P and stability under alteration all follow directly from the existing predicates. The curve case then rests on finiteness of normalization for quasi-excellent schemes and on resolution of curves from SchemeAndStackFoundations.
- **Riemann–Zariski spaces of pointed schemes (PA.1)** — nothing has been started. This layer is the prerequisite for the tame-distillation layers PA.2–PA.3, and it can proceed in parallel with the rest of PA.0.
