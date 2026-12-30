<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric degree and Tate character (0.4); classical isotypic decomposition and Sp₂/SO₃ checks (0.8–0.9); cyclotomic normalisation in 0.2","state":"partial"},{"id":"Layer 1","remaining":"continuous W_E cohomology (1.3, 1.10); SR.6.1 comparison in 1.1; scheme-level 1.13–1.15; 1.6–1.9, 1.11, 1.16–1.18","state":"partial"},{"id":"Layer 2","remaining":"Haboush and finite generation beyond GLₙ (2.2); 2.4 beyond GLₙ; 2.6; 2.13–2.15 laws and centre map; 2.8, 2.11, 2.16","state":"partial"},{"id":"Layer 3","remaining":"3.1 trace–determinant bijection; universal projected algebra in 3.2; 3.3–3.6, 3.9; the 3.8 comparison","state":"partial"},{"id":"Layer 4","remaining":"good filtrations (4.1) and everything built on them; very-good-characteristic half of 4.23; descent in 4.24","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: relative Hopf modules, rigid comodules, equivariant bundles as retracts of induced bundles","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layers 0–3 have many milestones, usually for GLₙ, the discretized Weil group, linearly or geometrically reductive groups, or abstract groups. Layer 4 has a few results from §§4.1, 4.23 and 4.24. Layers 5 and 6 have only groundwork.

### Named results

- **Finite wild ramification of Langlands parameters.** Over a noetherian I-adic ring with p invertible, a cocycle on the Weil group is trivial on an open subgroup of wild inertia exactly when its coordinates are FG-continuous there ([`isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/FiniteWildRamification.html#TauCeti.ClassFieldTheory.isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous)).
- **Weil–Deligne parameters are cocycles with exponential monodromy.** (c, N) ↦ exp(τ(w)N)·c(w) is a bijection onto the cocycles that equal exp(τN) near the identity, with N unique ([`tameCocycleEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/CocycleExponential.html#TauCeti.LocalCrossedWeilDeligneParameter.tameCocycleEquiv)).
- **Geometric reductivity of GLₙ.** Over any infinite field, in any characteristic, GLₙ is geometrically reductive ([`isGeometricallyReductive_coordinateHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/GeometricallyReductive.html#TauCeti.GeneralLinear.isGeometricallyReductive_coordinateHopfAlgebra)). Quotients by such groups are [universally submersive](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Quotient/ComoduleAlgebra.html#TauCeti.ComoduleAlgebra.AffineQuotient.universally_isQuotientMap_projection), with one closed orbit per geometric fibre.
- **Tate duality for the finite-wild Weil quotients.** With finite projective coefficients and p invertible, the cohomology of W_K⁰/P is perfect of amplitude [0, 2] and Euler characteristic zero. It is dual to that of the dual twisted by χ(F) = q ([`derivedDualityIsoQuotient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Cohomology.html#TauCeti.ClassFieldTheory.WeilDiscretization.derivedDualityIsoQuotient)).
- **Smooth centralizers.** Over a semisimple ring, centralizers in a smooth group G are smooth when some representation of G has an equivariant retraction of its differential. Hence every centralizer in GLₙ is formally smooth ([`smooth_quotient_centralizerHopfIdeal_of_retraction`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Centralizer/Smooth.html#BialgHom.smooth_quotient_centralizerHopfIdeal_of_retraction)).

### Notable definitions and infrastructure

- **L-parameters on the discretized Weil group.** An [L-parameter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Basic.html#TauCeti.LParameter) is a crossed cocycle with FG-continuous coordinates, or equivalently a condensed cocycle. Restriction identifies [those of W_K with those of W_K⁰](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Weil/Discretization.html#TauCeti.LParameter.weilDiscretizationEquiv), so Layer 1 works with a finitely presented group.
- **The parameter scheme.** The [parameter scheme](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/ParameterScheme/Basic.html#TauCeti.ClassFieldTheory.WeilDiscretization.parameterScheme) of W_K⁰ represents the locally constant cocycles. It is a disjoint union of affine strata of finite presentation, which is the content of §1.2.
- **Excursion data.** An [excursion datum](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Power/Excursion.html#TauCeti.ExcursionDatum) (I, V, α, β, γ) gives an operator through creation and annihilation maps. The operator does not depend on the splitting, and on representations of Qᴵ it is a scalar. This starts §§2.12–2.14.

### Roadmap coverage

**Layer 0 is partial.** §§0.1, 0.3 and 0.7 are done, and §0.2 is done except the cyclotomic normalisation. §§0.5, 0.6 and 0.8 hold for abstract groups, without the Sp₂ and SO₃ checks. §0.9 has Lang(G) → Wild(G), its compatibility with forgetting, and one-dimensional classical enhancements, but not the GL/Sp/O isotypic decomposition. §0.4 has the dense-model and W_K⁰ comparisons, but a search found no geometric degree or Tate character.

**Layer 1 is partial.** §1.2 is done for the discretized Weil group. §§1.3 and 1.10 hold for W_K⁰/P, but not for continuous cohomology of W_E. §1.1 has a finitely presented algebra corepresenting finite-wild L-parameters, not yet compared with the SR.6.1 scheme. §1.14 has pointwise quasi-unipotence and the exponential from the nilpotent cone onto the unipotent cone. §1.15 holds cocycle by cocycle, §1.13 for finite Q, §1.5 for tame GLₙ and §1.4 as a bound; §1.12 lacks invariant forms. Nothing was found for §§1.6–1.9, 1.11 or 1.16–1.18.

**Layers 2 and 3 are partial.** §2.1 is done. §2.2 holds for geometrically reductive groups over a field, so far GLₙ and linearly reductive groups, with finite generation only for the latter. §§2.3–2.4 hold for GLₙ and §2.5 for abstract groups. §2.6 has its reduction to tuples, and §2.13 has data and operators but not their laws. §§2.7 and 2.9 lack their SR.6.3 identifications, and §2.10 is untwisted. Nothing was found for §§2.8, 2.11 or 2.15–2.16. §3.7 is done. §3.2 has relative pseudocharacters with projection but no universal projected algebra, §3.8 has its first fundamental theorem for GL_d, and §3.1 lacks the trace–determinant bijection.

**Layer 4 is partial.** It has §4.24's stabilizer criterion and the GLₙ and reductive-pair parts of §4.23. From §4.1 it has a good filtration dimension and H¹ vanishing for induced GLₙ-modules, but no good filtrations. **Layers 5 and 6 are untouched** apart from groundwork.

## The frontier

- **Geometric reductivity beyond GLₙ (§2.2).** Haboush's theorem for reductive groups and finite generation of invariants remain.
- **Geometric degree and Tate character (§0.4).** The degree negation and q^{−d_geo} remain. The Weil-group forms of §§1.1 and 1.13 wait on them.
- **Continuous Weil cohomology (§§1.3, 1.10).** The discrete results for W_K⁰/P still have to be identified with condensed cohomology of W_E.
- **Good filtrations (§4.1).** Only the dimension function exists; the definition, Donkin's criterion, tensor stability and the filtration of O(G) remain.
- **Excursion operators (§§2.13–2.15).** Reindexing and tensor laws, the coefficient-function comparison and the excursion centre map remain.
