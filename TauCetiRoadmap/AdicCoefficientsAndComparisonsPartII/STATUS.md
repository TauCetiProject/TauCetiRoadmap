<!--tauceti-status:v1 {"roadmap":"AdicCoefficientsAndComparisonsPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer PA.0","remaining":"pseudo-projectivity, flattening, non-separated Chow, rest of snc supports (§0.8), universal P-resolvability and dims 1-3; normalization example","state":"partial"},{"id":"Layer PA.1","remaining":"§§1.2-1.8: Riemann-Zariski space as a limit, valuative points, compactness, restriction maps, Val_K, affine comparison","state":"partial"},{"id":"Layer PA.2","state":"untouched"},{"id":"Layer PA.3","state":"untouched"},{"id":"Layer PA.4","state":"untouched"},{"id":"Layer PA.5","state":"untouched"},{"id":"Layer PA.6","state":"untouched"}],"readme_sha":"90721e339c17b45178dc236e17d14354c186afe91ab55b1484e2947d9f0c26c4","roadmap":"AdicCoefficientsAndComparisonsPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: AdicCoefficientsAndComparisonsPartII

This file documents the status of the AdicCoefficientsAndComparisonsPartII roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer PA.0's definitions of degree-controlled alterations are complete except for one example, and its snc supports are partly in place. Pseudo-projectivity, flattening, the non-separated Chow lemma and universal resolvability are not started. Layer PA.1 has its pointed schemes and their modifications but not yet the Riemann–Zariski space. Layers PA.2–PA.6 are untouched, and so none of the main theorems has been reached: Temkin's theorem, Gabber's prime-to-ℓ theorem and the odd-degree theorem.

### Named results

- **Degree-one alterations are modifications** — from an integral scheme to a reduced one, a morphism is a ∅-alteration exactly when it is a modification ([`isPAlteration_empty_iff_isModification`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/PAlteration.html#AlgebraicGeometry.Scheme.Hom.isPAlteration_empty_iff_isModification)).
- **Finiteness of lost residue characteristics** — a dominant finite-type morphism to a noetherian scheme S keeps all but finitely many of the residue characteristics of S ([`finite_residueChars_diff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Scheme/ResidueCharacteristics.html#AlgebraicGeometry.Scheme.Hom.finite_residueChars_diff)). Its proof needed a scheme-theoretic form of Krull's principal ideal theorem.
- **Comparison with integral alterations** — from an irreducible source, a noetherian alteration is the same thing as an alteration in the integral sense of SchemeAndStackFoundations ([`isNoetherianAlteration_iff_isAlteration`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/NoetherianAlteration.html#AlgebraicGeometry.Scheme.Hom.isNoetherianAlteration_iff_isAlteration)).
- **Spreading out generic finiteness** — a proper morphism is finite over the generic points of its target exactly when it is finite over some open set containing all of them ([`isFiniteOverGenericPoints_iff_exists_isFinite_morphismRestrict`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/NoetherianAlteration.html#AlgebraicGeometry.Scheme.Hom.isFiniteOverGenericPoints_iff_exists_isFinite_morphismRestrict)).
- **Components of snc supports are divisorial** — every irreducible component of a strict normal crossings support has codimension one ([`coheight_eq_one_of_isGenericPoint`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCrossings/Support.html#AlgebraicGeometry.Scheme.IsSNCSupport.coheight_eq_one_of_isGenericPoint)).

### Notable definitions and infrastructure

- **P-alterations** ([`IsPAlteration`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/PAlteration.html#AlgebraicGeometry.Scheme.Hom.IsPAlteration)) — the degree-controlled alterations in which every later statement is phrased. They are closed under composition and under enlarging P. They include isomorphisms, thickenings and X_red → X, and [separable alterations](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/PAlteration.html#AlgebraicGeometry.Scheme.Hom.IsSeparableAlteration) sit alongside them.
- **Strict normal crossings supports** ([`IsSNCSupport`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/NormalCrossings/Support.html#AlgebraicGeometry.Scheme.IsSNCSupport)) — possibly empty supports of snc divisors. Together with P-alterations they are the ingredients of universal P-resolvability.
- **Pointed schemes and their modifications** ([`PointedScheme.Modification`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PointedScheme/Basic.html#TauCeti.AlgebraicGeometry.PointedScheme.Modification)) — a cofiltered category in which tight modifications are cofinal via the [tight hull](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/PointedScheme/Basic.html#TauCeti.AlgebraicGeometry.PointedScheme.Modification.tightHullι). It is the index category over which the Riemann–Zariski space is to be a limit.

### Roadmap coverage

PA.0 is partial. §§0.1–0.2 (residue characteristics, maximal domination) are done. §§0.3–0.4 are done apart from one example, that the normalization of S_red is an alteration for quasi-excellent S. §0.8 has the definition, the empty support, closedness, regularity along the support, codimension one of components and restriction to opens. It still lacks unions of components, Cartier sub-supports and smooth preimages. §§0.5–0.7 and §§0.9–0.12 are not started: pseudo-projectivity, flattening, the non-separated Chow lemma, universal P-resolvability and its cases in dimensions one to three. PA.1 is partial: §1.1 is done, and §§1.2–1.8 are not started (the RZ space, valuative points, compactness, restriction maps, Val_K, the affine comparison). PA.2–PA.6 are untouched: tame distillation, log regular pairs, stable modification of relative curves, and the final desingularization theorems.

## The frontier

- **Finish snc supports (§0.8)** — unions of irreducible components, supports of effective Cartier divisors inside an snc support, and preimages under smooth morphisms of regular schemes.
- **Universal P-resolvability (§0.9) and dimension ≤ 1 (§0.10)** — the definition, monotonicity in P and stability under alteration only need P-alterations and snc supports, which are now both available. The curve case also needs finiteness of normalization for quasi-excellent schemes, the same input as the remaining §0.3 example.
- **Riemann–Zariski spaces of pointed schemes (§§1.2–1.4)** — the limit over the now-available cofiltered category of modifications, valuative points, and compactness with the bijection to valuative points. The affine comparison (§1.8) also waits on §§0.5 and 0.7.
- **Pseudo-projectivity and the non-separated Chow lemma (§§0.5–0.7)** — the tree has [Chow's lemma for separated schemes over an affine base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow.html#TauCeti.AlgebraicGeometry.exists_chowModification_of_finite_irreducibleComponents), but nothing yet for local isomorphisms, flattening by admissible blow-ups or the non-separated case.
- **Normalization as an alteration (§0.3)** — show that Nor(S_red) → S is an alteration for quasi-excellent S. This is the last open item of §§0.3–0.4.
