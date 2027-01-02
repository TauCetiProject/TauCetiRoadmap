<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric degree and Tate character (0.4); classical isotypic decomposition and Sp₂/SO₃ checks (0.8–0.9); cyclotomic normalisation in 0.2","state":"partial"},{"id":"Layer 1","remaining":"continuous W_E cohomology (1.3, 1.10); invariant forms in 1.12; 1.16 and the rest of 1.17–1.18; geometric-degree form of 1.13; 1.6–1.9, 1.11","state":"partial"},{"id":"Layer 2","remaining":"Haboush and finite generation beyond GLₙ (2.2); semisimple closed orbits (2.6); 2.13–2.15 laws and centre map; 2.8, 2.16","state":"partial"},{"id":"Layer 3","remaining":"reconstruction beyond GL_d (3.3); Weil continuity for reconstructed lifts (3.4–3.5); universal projected algebra in 3.2; 3.6, 3.9","state":"partial"},{"id":"Layer 4","remaining":"Donkin's criterion, tensor stability and O(G) for 4.1 and what builds on them; very-good half of 4.23; descent in 4.24","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: relative Hopf modules, rigid comodules, equivariant bundles as retracts of induced bundles","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layers 0–3 each have many milestones. These are usually for GLₙ, linearly or geometrically reductive groups, the discretized Weil group, or ℚ_ℓ-coefficients. Layer 4 has scattered pieces. Layers 5 and 6 have not begun beyond groundwork.

### Named results

- **The Taylor–Rouquier theorem.** Over an algebraically closed field of characteristic zero, every d-dimensional pseudocharacter is the trace of a d-dimensional representation, which can be taken semisimple for groups ([`exists_algHom_trace_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Pseudocharacter/Reconstruction.html#TauCeti.IsPseudocharacter.exists_algHom_trace_eq), [`exists_gl_trace_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/TraceIdentities.html#TauCeti.IsPseudocharacter.exists_gl_trace_eq)).
- **Grothendieck's monodromy theorem and the Weil–Deligne comparison.** An L-parameter over ℚ_ℓ is exp(τN) near the identity of inertia ([`exists_hasExpMonodromy`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/LParameter.html#TauCeti.LParameter.exists_hasExpMonodromy)). L-parameters therefore correspond to Weil–Deligne parameters, compatibly with gauge and coefficients ([`weilDeligneEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/LParameter.html#TauCeti.LParameter.weilDeligneEquiv)).
- **Finite wild ramification of Langlands parameters.** Over a noetherian I-adic ring with p invertible, a cocycle on the Weil group is trivial on an open subgroup of wild inertia exactly when its coordinates are FG-continuous there ([`isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/FiniteWildRamification.html#TauCeti.ClassFieldTheory.isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous)).
- **Geometric reductivity of GLₙ.** GLₙ is geometrically reductive over any infinite field, in every characteristic ([`isGeometricallyReductive_coordinateHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/GeometricallyReductive.html#TauCeti.GeneralLinear.isGeometricallyReductive_coordinateHopfAlgebra)). As a result, affine quotients by GLₙ are universally submersive, with one closed orbit in each geometric fibre.
- **Tate duality for the finite-wild Weil quotients.** With finite projective coefficients and p invertible, the cohomology of W_K⁰/P is perfect of amplitude [0, 2] with Euler characteristic zero, and it is dual to the cohomology of the dual twisted by q ([`derivedDualityIsoQuotient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Cohomology.html#TauCeti.ClassFieldTheory.WeilDiscretization.derivedDualityIsoQuotient)).

### Notable definitions and infrastructure

- **L-parameters on the discretized Weil group.** An [L-parameter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Basic.html#TauCeti.LParameter) is a crossed cocycle with FG-continuous coordinates. Restriction [identifies those of W_K with those of W_K⁰](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Weil/Discretization.html#TauCeti.LParameter.weilDiscretizationEquiv), so Layer 1 can work with a finitely presented group.
- **The parameter scheme.** The [parameter scheme](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/ParameterScheme/Basic.html#TauCeti.ClassFieldTheory.WeilDiscretization.parameterScheme) of W_K⁰ is a disjoint union of affine strata of finite presentation.
- **Excursion families.** The invariant word algebra [represents excursion families](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/InvariantWord/ExcursionFamily/Basic.html#TauCeti.InvariantWordAlgebra.ExcursionFamily.homEquiv). Its torsion-free quotient [represents the condensed ones](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/InvariantWord/ExcursionFamily/TorsionFree.html#TauCeti.CrossedCocycle.IsDiscretization.torsionFreePointsEquiv), independently of the discretization. This is the bridge from Layer 2's excursion algebras to Layer 3's pseudocharacters.

### Roadmap coverage

**Layer 0 is partial.**
- Done: §§0.1, 0.3 and 0.7, and §0.2 except the cyclotomic normalisation.
- §§0.5, 0.6 and 0.8 hold for abstract groups.
- §0.9 lacks the classical isotypic decomposition.
- §0.4 has its comparisons but no geometric degree or Tate character.

**Layer 1 is partial.**
- §1.2 is done for W_K⁰.
- §§1.14–1.15 hold for L-parameters over ℚ_ℓ.
- §§1.3 and 1.10 hold for W_K⁰/P, but not yet for W_E.
- §1.12 has the scheme-theoretic coadjoint nilpotent cone and the fundamental-degree criterion for very good primes, but no invariant forms.
- §1.17 has only the degree-two Ext operators.
- §1.18 has only nilpotence of twisted coadjoint invariants.
- Nothing was found for §§1.6–1.9, 1.11 or 1.16.

**Layer 2 is partial.**
- Done: §§2.1 and 2.10, and most of §2.11.
- §2.2 holds for GLₙ and linearly reductive groups.
- §§2.3–2.4 hold for GLₙ.
- §2.6 has closed gauge orbits, which invariants separate, but not their identification with semisimple parameters.
- §2.13 has data but no laws.
- Nothing was found for §§2.8, 2.15 or 2.16.

**Layer 3 is partial.**
- Done: §3.1, whose rational [trace–determinant bijection](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/OfPseudocharacter.html#TauCeti.Determinant.traceEquiv) is in the tree, §3.7, and §3.8 for GL_d in characteristic zero.
- §3.3 holds only for GL_d.
- §§3.4–3.5 have continuity from invariants for linearly reductive groups.

**Layer 4 is partial.**
- §4.1 has good filtrations relative to induced comodules, a dimension function and H¹ vanishing for GLₙ.
- §4.23 has its GLₙ and reductive-pair parts.
- §4.24 has its stabilizer criterion.

**Layers 5 and 6 are untouched.**

## The frontier

- **Geometric degree and Tate character (§0.4).** The degree negation and w ↦ q^{−d_geo(w)} remain. The Weil-group form of §1.13 waits on them.
- **Good filtrations (§4.1).** Good filtrations are now defined. Donkin's criterion, tensor stability and the filtration of O(G) remain, and a search found none of them.
- **Closed orbits are semisimple (§2.6).** Invariants already separate closed gauge orbits. The Hilbert–Mumford–Kempf limit and Richardson's criterion remain.
- **Geometric reductivity beyond GLₙ (§2.2).** Haboush's theorem for reductive groups and finite generation of invariants remain.
- **Excursion operator laws (§§2.13–2.15).** The reindexing and tensor laws, the coefficient-function comparison and the excursion centre map remain.
