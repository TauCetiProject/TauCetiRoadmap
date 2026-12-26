<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"geometric degree, Tate character and ℓ-adic model comparison (0.4); classical admissible parameters and Sp₂/SO₃ checks; 0.9; cyclotomic normalisation in 0.2","state":"partial"},{"id":"Layer 1","remaining":"1.3/1.10 beyond the discrete tame group; scheme-level 1.13-1.15; invariant forms and Chevalley restriction in 1.12; 1.1, 1.6-1.9, 1.11, 1.16-1.18","state":"partial"},{"id":"Layer 2","remaining":"2.2 beyond linearly reductive, 2.3-2.4 beyond GL_n, closed orbits 2.6, SR.6.3 identifications, 2.10 twisted, 2.12 creation maps; 2.8, 2.11, 2.13-2.16","state":"partial"},{"id":"Layer 3","remaining":"3.1 lacks the rational trace-determinant bijection; 3.2-3.6 and 3.8-3.9 remain","state":"partial"},{"id":"Layer 4","remaining":"everything except the stabilizer criterion of 4.24, starting with good filtrations (4.1)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: representations of powers, relative Hopf modules, rigid finite projective comodules","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 now has condensed L-parameters and finite wild ramification, but lacks the geometric degree, the classical admissible parameters and §0.9. Layers 1–3 have many milestones, usually only for GLₙ, the discrete tame group, linearly reductive groups or abstract groups. Layer 4 has only §4.24's stabilizer criterion. Layers 5–6 have only groundwork.

### Named results

- **Finite wild ramification of Langlands parameters.** Over a noetherian I-adic ring with p invertible, a cocycle on the Weil group is trivial on an open subgroup of wild inertia exactly when its coordinates are FG-continuous there ([`isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/FiniteWildRamification.html#TauCeti.ClassFieldTheory.isOpen_wildCutoff_comap_wildInertiaSubgroup_subgroupOf_iff_forall_fgContinuous)).
- **Weil–Deligne parameters are cocycles with exponential monodromy.** The map (c, N) ↦ exp(τ(w)N)·c(w) is a bijection onto the cocycles of the local Weil group equal to exp(τN) near the identity, with N unique ([`tameCocycleEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/CocycleExponential.html#TauCeti.LocalCrossedWeilDeligneParameter.tameCocycleEquiv)).
- **Tate duality for the tame group.** With finite projective coefficients, the derived cohomology of the discrete tame group is perfect and dual to that of the dual twisted by χ(F) = q ([`derivedDualityIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/Tame/DerivedDuality.html#TauCeti.TameCohomology.derivedDualityIso)).
- **Semisimple equals completely reducible for GLₙ.** A representation is semisimple exactly when every parabolic containing its image has a Levi containing a conjugate of it ([`isSemisimpleRepresentation_ofGL_iff_exists_levi`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Semisimple.html#MonoidHom.isSemisimpleRepresentation_ofGL_iff_exists_levi)).
- **The local Weil group has trivial centre.** It follows from slimness of the absolute Galois group ([`center_weilGroup_eq_bot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Center.html#TauCeti.ClassFieldTheory.center_weilGroup_eq_bot)).

### Notable definitions and infrastructure

- **L-parameters.** An [L-parameter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Basic.html#TauCeti.LParameter) is a crossed cocycle with FG-continuous coordinates. It is [equivalently a condensed crossed cocycle](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LParameter/Condensed.html#TauCeti.LParameter.condensedEquiv) with relatively discrete coefficients, or a lift to G(A) ⋊ Q, compatibly with gauge, restriction and coefficient change. The discrete models and §1.1 build on it.
- **Wild enhancement groups.** The [wild enhancement group](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/EnhancementGroup/Basic.html#TauCeti.WildInertialParameter.WildEnhancementGroup) S_ρ is Z(C(ρ))^{φ(W)} modulo central elements when W has trivial centre. Restriction of enhancements supplies §0.9's inputs.
- **Semisimple crossed cocycles.** A cocycle is [semisimple](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/CrossedCocycle/Semisimple.html#TauCeti.CrossedCocycle.IsSemisimple) when its image in G ⋊ Q is completely reducible. A cocharacter-limit test sets up §2.6.

### Roadmap coverage

**Layer 0 is partial.** §§0.1 and 0.7 are done, and §0.3 is done at the level of crossed cocycles. §0.2 is done except the comparison of cyclotomic normalisations after adjoining √q, which a search did not find. §§0.5, 0.6 and 0.8 are done for abstract groups, but the classical admissible parameters and the Sp₂/SO₃ checks are missing. §0.4 has unramified Weil characters and the [extension of locally constant cocycles from the dense model](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/DiscreteCocycle.html#TauCeti.ClassFieldTheory.WeilDiscretization.exists_isLocallyConstant_comap_toWeil_eq_iff). It has no geometric degree, Tate character or ℓ-adic model comparison. Nothing was found for §0.9.

**Layer 1 is partial.** §§1.3 and 1.10 hold for the discrete tame group. §1.5 holds for tame GLₙ; §1.2 is abstract and §1.4 a bound only. §1.12 has the nilpotent cone and the very-good-prime criterion, but no invariant forms or positive-characteristic Chevalley restriction were found. §1.13 holds on the local Weil group for finite Q. §1.14 has the exponential and the tame correspondence; §1.15 holds cocycle by cocycle. §1.1, §§1.6–1.9, §1.11 and §§1.16–1.18 are not done.

**Layer 2 is partial.** §2.1 is done; §2.2 holds for linearly reductive groups, §§2.3–2.4 for GLₙ, §2.5 for abstract groups; §§2.7 and 2.9 lack only their SR.6.3 identifications. §2.10 is untwisted, and §2.12 has no creation or annihilation maps. Coefficient functions on G^I exist, but no excursion operators. §§2.8, 2.11 and 2.13–2.16 are not done. **Layer 3 is partial:** §3.7 is done, and §3.1 lacks the rational trace–determinant bijection.

**Layer 4 is partial** only through §4.24's [stabilizer criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/Invariant/StabilizerCriterion.html#TauCeti.IsIntegralClosure.etale_iff_forall_isMaximal_inertia_le), proved over noetherian normal domains. No descent of étaleness to φ//G and no good filtrations were found. **Layers 5 and 6 are untouched** apart from groundwork: representations of powers, relative Hopf modules and rigid finite projective comodules.

## The frontier

- **Geometric degree and discrete models (§0.4).** The geometric degree, the Tate character, and the identification of ℓ-adically continuous dense-model cocycles with L-parameters remain. They block the Weil-group versions of §§1.3, 1.10 and 1.13, and §1.1.
- **Continuous Weil cohomology (§§1.3, 1.10).** With finite wild ramification, an open wild kernel can now be killed; passing from the discrete tame group to W_E remains, and needs §0.4.
- **Scheme-level monodromy (§§1.14–1.15).** Remaining: exponential monodromy of the universal finite-wild cocycle, the nilpotent cone as unipotent variety, and the Ĥ-equivariant isomorphism with Par_WD. For GL(V) over a field, [Grothendieck's monodromy theorem for the Weil group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/EllAdic.html#TauCeti.exists_hasExpMonodromy_weilGroup) is already available.
- **Closed parameter orbits (§2.6).** Closed orbits should be the semisimple cocycles. The criterion exists; the theorem also needs §2.2 beyond linearly reductive groups.
- **Good filtrations (§4.1).** Not begun; most of Layers 4–6 depend on them.
