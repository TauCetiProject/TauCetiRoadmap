<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric degree and Tate character (0.4); Lang(G) → Wild(G) in 0.9; classical Sp₂/SO₃ checks; cyclotomic normalisation in 0.2","state":"partial"},{"id":"Layer 1","remaining":"1.1 identification with the condensed functor; 1.3/1.10 beyond the tame group; scheme-level 1.13-1.15; 1.6-1.9, 1.11, 1.16-1.18","state":"partial"},{"id":"Layer 2","remaining":"2.2 beyond linearly reductive, 2.3-2.4 beyond GL_n, 2.6, SR.6.3 identifications, 2.10 twisted; 2.8, 2.11-2.16","state":"partial"},{"id":"Layer 3","remaining":"3.1 rational trace-determinant bijection; 3.2-3.6, 3.9; the 3.8 comparison itself","state":"partial"},{"id":"Layer 4","remaining":"good filtrations (4.1) and everything built on them; very-good-characteristic half of 4.23; descent in 4.24","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: relative Hopf modules, rigid comodules, equivariant bundles as retracts of induced bundles","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layers 0–3 have many milestones, usually only for GLₙ, the discrete tame group, linearly reductive groups or abstract groups. Layer 4 has §4.24's stabilizer criterion and the GLₙ and reductive-pair parts of §4.23. Layers 5–6 have only groundwork.

### Named results

- **Smooth centralizers.** Over a semisimple commutative ring, the centralizer of a homomorphism into a smooth group G is smooth when some representation of G has an equivariant retraction of its differential. In particular every centralizer in GLₙ is formally smooth ([`smooth_quotient_centralizerHopfIdeal_of_retraction`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Centralizer/Smooth.html#BialgHom.smooth_quotient_centralizerHopfIdeal_of_retraction), [`formallySmooth_quotient_centralizerHopfIdeal_generalLinear`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Centralizer.html#BialgHom.formallySmooth_quotient_centralizerHopfIdeal_generalLinear)).
- **Finite wild ramification of Langlands parameters.** Over a noetherian I-adic ring with p invertible, a cocycle on the Weil group is trivial on an open subgroup of wild inertia exactly when its coordinates are FG-continuous there ([`isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/FiniteWildRamification.html#TauCeti.ClassFieldTheory.isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous)).
- **Weil–Deligne parameters are cocycles with exponential monodromy.** The map (c, N) ↦ exp(τ(w)N)·c(w) is a bijection onto the cocycles of the local Weil group that equal exp(τN) near the identity, and N is unique ([`tameCocycleEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/CocycleExponential.html#TauCeti.LocalCrossedWeilDeligneParameter.tameCocycleEquiv)).
- **Tate duality for the tame group.** With finite projective coefficients, the derived cohomology of the discrete tame group is perfect and dual to the cohomology of the dual twisted by χ(F) = q ([`derivedDualityIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Tame/DerivedDuality.html#TauCeti.TameCohomology.derivedDualityIso)).
- **Enhancements of classical parameters are characters.** For fixed-inverted actions, which cover orthogonal, symplectic and unitary L-groups, enhancement groups have exponent two, so every irreducible enhancement is one-dimensional ([`enhancementGroup_sq_eq_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/Classical/EnhancementGroup.html#MonoidHom.IsFixedInvertedAction.enhancementGroup_sq_eq_one)).

### Notable definitions and infrastructure

- **L-parameters.** An [L-parameter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Basic.html#TauCeti.LParameter) is a crossed cocycle with FG-continuous coordinates. It is [equivalently a condensed crossed cocycle](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Condensed.html#TauCeti.LParameter.condensedEquiv). It now [extends from dense subgroups](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/DenseExtension.html#TauCeti.LParameter.exists_forall_apply_eq), which is the start of §0.4's ℓ-adic comparison.
- **The centralizer Hopf ideal.** The [centralizer](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Centralizer/Basic.html#BialgHom.centralizerHopfIdeal) of a homomorphism L → G is a scheme-theoretic subgroup, finitely generated when G has finite type. It is the object in which §4.23's smoothness questions are posed.
- **Coinvariant base change.** For a linearly reductive group, [invariants commute with every base change over the invariant ring](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/BaseChange/Coinvariants.html#TauCeti.ComoduleAlgebra.coinvariantsBaseChangeEquiv). This underlies §2.2's universal submersiveness.

### Roadmap coverage

**Layer 0 is partial.** §§0.1 and 0.7 are done, and §0.3 is done for crossed cocycles. §0.2 is done except the comparison of cyclotomic normalisations after adjoining √q. §§0.5, 0.6 and 0.8 hold for abstract groups, without the Sp₂/SO₃ checks. §0.4 has dense-model extension of cocycles and L-parameters. A search found only the arithmetic Weil degree, with no geometric degree and no Tate character. In §0.9, enhancements of classical parameters are one-dimensional. There is no restriction map to Wild(G), and no isotypic decomposition into GL, Sp and O factors.

**Layer 1 is partial.** §§1.3 and 1.10 hold for the discrete tame group, and §1.5 for tame GLₙ. §1.1 has the generators-and-relators presentation but not the identification with the condensed functor. §1.2 is abstract, §1.4 a bound, §1.12 lacks invariant forms. §1.13 holds for finite Q, and §§1.14–1.15 cocycle by cocycle. §§1.6–1.9, 1.11 and 1.16–1.18 are not done.

**Layer 2 is partial.** §2.1 is done. §2.2 is done for linearly reductive groups. §§2.3–2.4 hold for GLₙ and §2.5 for abstract groups. §2.6 has its reduction to tuples. §§2.7 and 2.9 lack their SR.6.3 identifications, §2.10 is untwisted, and §§2.8, 2.11–2.16 are not done. **Layer 3 is partial.** §3.7 is done. §3.1 lacks the rational trace–determinant bijection: a search found only that traces of determinants are pseudocharacters. §3.8 has its first fundamental theorem for GL_d.

**Layer 4 is partial.** It has §4.24's stabilizer criterion and the GLₙ and reductive-pair parts of §4.23. Nothing was found for good filtrations. **Layers 5 and 6 are untouched** apart from groundwork., such as equivariant bundles as retracts of induced ones.

## The frontier

- **Geometric degree and Tate character (§0.4).** Dense-model extension now exists. The degree negation, the Tate character, and the natural identification of ℓ-adic dense-model cocycles with L-parameters remain. They block §1.1's identification and the Weil-group forms of §§1.3, 1.10 and 1.13.
- **Very good characteristic in §4.23.** The reductive-pair criterion is done. Smoothness of centralizers in very good characteristic, and separability of orbit maps on tuples, remain.
- **Extended wild parameters (§0.9).** One-dimensionality of classical enhancements is done. The classical centralizer decomposition, the restriction Lang(G) → Wild(G) and its compatibility with forgetting remain.
- **Closed parameter orbits (§2.6).** Cocycle orbits now reduce to tuple orbits. The theorem still needs §2.2 beyond linearly reductive groups and §2.4 for generalized reductive groups.
- **Good filtrations (§4.1).** Not begun. Most of Layers 4–6 depend on it.
