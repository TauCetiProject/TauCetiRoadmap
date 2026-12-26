<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"condensed cocycles in 0.2, Par_P and finite wild ramification in 0.3, geometric degree and model comparison in 0.4, classical admissible parameters, 0.9","state":"partial"},{"id":"Layer 1","remaining":"1.2 and 1.13-1.15 beyond abstract or pointwise form; 1.4-1.5 beyond the discrete tame group; 1.1, 1.6-1.11 and 1.16-1.18 remain","state":"partial"},{"id":"Layer 2","remaining":"2.2 beyond linearly reductive, 2.3-2.4 beyond GL_n, closed orbits 2.6, SR.6.3 identifications, 2.10 twisted, 2.12 creation maps; 2.8, 2.11, 2.13-2.16","state":"partial"},{"id":"Layer 3","remaining":"3.1 lacks the rational trace-determinant bijection; 3.2-3.6 and 3.8-3.9 remain","state":"partial"},{"id":"Layer 4","remaining":"groundwork only (comodule and parabolic cohomology); good filtrations 4.1 onward not begun","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: representations of powers, relative Hopf modules, retracts over linearly reductive coalgebras","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0's abstract group theory is nearly complete, but there are no condensed L-parameters, no geometric degree and nothing for §0.9. Layers 1–3 have many milestones, usually only for GLₙ, the discrete tame group, linearly reductive groups, or abstract groups in place of the Weil group. Layers 4–6 have only groundwork.

### Named results

- **The local Weil group has trivial centre.** It follows from slimness of the absolute Galois group, with Artin–Schreier theory in characteristic p ([`center_weilGroup_eq_bot`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Center.html#TauCeti.ClassFieldTheory.center_weilGroup_eq_bot)).
- **The tame Weil–Deligne correspondence in affine groups.** Quasi-unipotent tame pairs (u, F) correspond to triples (u₀, F, N) with u = u₀ · exp N, where N is the monodromy operator. It is equivariant for coboundaries and natural in the group ([`tamePairEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Tame/GroupValued.html#TauCeti.HopfAlgebra.tamePairEquiv)).
- **The tame representation scheme of GLₙ is a complete intersection.** Over every ring it is standard syntomic of relative dimension n² ([`isStandardSyntomicOfRelativeDimension_representationAlgebra_tameGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/RepresentationScheme/Tame/Syntomic.html#TauCeti.GeneralLinear.isStandardSyntomicOfRelativeDimension_representationAlgebra_tameGroup)).
- **Semisimple equals completely reducible for GLₙ.** A representation is semisimple exactly when every parabolic containing its image has a Levi containing a conjugate of it ([`isSemisimpleRepresentation_ofGL_iff_exists_levi`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Semisimple.html#MonoidHom.isSemisimpleRepresentation_ofGL_iff_exists_levi)).
- **Unique closed orbits in quotient fibres.** For a linearly reductive group over an algebraically closed field, each fibre of X → X//G contains exactly one closed orbit ([`existsUnique_isClosed_orbit_subset_preimage_projection_of_isLinearlyReductive`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Quotient/ClosedOrbit.html#TauCeti.ComoduleAlgebra.AffineQuotient.existsUnique_isClosed_orbit_subset_preimage_projection_of_isLinearlyReductive)).

### Notable definitions and infrastructure

- **Wild enhancement groups.** The [wild enhancement group](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/EnhancementGroup/Basic.html#TauCeti.WildInertialParameter.WildEnhancementGroup) S_ρ is identified with Z(C(ρ))^{φ(W)} modulo the central elements when W has trivial centre. It receives enhancements of full parameters through [restriction](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/EnhancementGroup/Restriction.html#TauCeti.WildInertialParameter.restrictEnhancement), which commutes with conjugation.
- **Semisimple crossed cocycles.** A cocycle is [semisimple](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/CrossedCocycle/Semisimple.html#TauCeti.CrossedCocycle.IsSemisimple) when its image in G ⋊ Q is completely reducible. It is tested [by cocharacter limits](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/CrossedCocycle/Semisimple.html#TauCeti.CrossedCocycle.isSemisimple_iff_exists_smul_eq) and is invariant under gauge.
- **Relatively discrete coefficients.** Over a noetherian profinite ring, the [relatively discrete condensed algebra](https://taucetiproject.org/docs/TauCeti/Condensed/RelativelyDiscrete.html#TauCeti.relativelyDiscrete) is §0.2's coefficient object.

### Roadmap coverage

**Layer 0 is partial.** §§0.1 and 0.7 are done. §§0.5, 0.6 and 0.8 are done for abstract groups, but the classical admissible parameters and the Sp₂/SO₃ checks are missing. The group theory of §0.3 is done. §0.2 has only coefficients. §0.4 has [unramified Weil characters](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Unramified/WeilCharacter.html#TauCeti.GaloisRep.weilUnramifiedCharacter) w ↦ α^{deg w}, but a search found no geometric degree and no comparison with discrete models. Nothing for §0.9 was found.

**Layer 1 is partial.** §1.2 holds abstractly: the finite-wild pieces form a filtration whose union is the disjoint union of its strata. It is not yet applied to Z¹(W_E, Ĥ). §1.3 holds for the discrete tame group. §1.5 holds for the tame GLₙ scheme, and §1.4 has only [a dimension bound](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/RepresentationScheme/Tame/Dimension.html#TauCeti.RepresentationScheme.ringKrullDim_representationAlgebra_tameGroup_le) for representations of the discrete tame group. §1.12 has the nilpotent cone with its points. §1.13 holds on the local Weil group for finite Q. §1.14 holds for affine groups over ℚ-algebras, without the comparison of nilpotent cone and unipotent variety. §1.15 has only the pointwise tame correspondence. §1.1, §§1.6–1.11 and §§1.16–1.18 are not done.

**Layer 2 is partial.** §2.1 has the affine quotient, and §2.2 holds for linearly reductive groups. §§2.3–2.4 hold for GLₙ. §2.5 is done for crossed cocycles of abstract groups, not yet for condensed parameters. §2.6 has only the computation of limits in semidirect products. §§2.7 and 2.9 lack only their identifications with SR.6.3. §2.10 has [the untwisted representing property](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/InvariantWord/Pseudocharacter.html#TauCeti.HopfAlgebra.Pseudocharacter.wordAlgebraHomEquiv). §2.12 has [a definition](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Power/Action.html#TauCeti.PowerRepAction) with fusion, but no creation or annihilation maps. §§2.8, 2.11 and 2.13–2.16 are not done.

**Layer 3 is partial.** §3.7 is done. §3.1 still lacks the rational trace–determinant bijection.

**Layers 4–6 are untouched** apart from groundwork: comodule cohomology, [vanishing of higher cohomology for dynamic parabolics](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/Cohomology.html#BialgHom.isZero_cohomology_succ_parabolic_trivial) with linearly reductive Levi, braided relative Hopf modules and representations of powers. A search found no good filtrations.

## The frontier

- **Condensed L-parameters (§0.2).** Condensed crossed cocycles with gauge and restriction are still needed. They block §0.3's finite-wild pieces, §0.4 and §1.1, and with them the move from abstract groups to the Weil group.
- **Extended wild parameters (§0.9).** The §0.8 inputs exist. The isotypic decomposition for classical groups, the restriction map Lang(G) → Wild(G), and the classical admissible parameters of §0.5 remain.
- **Closed parameter orbits (§2.6).** Closed orbits should be exactly the semisimple cocycles. The criterion and the semidirect limit computation exist. The theorem also needs §2.2 beyond linearly reductive groups.
- **Scheme-level monodromy (§§1.14–1.15).** Identify the nilpotent cone with the unipotent variety, then build the Ĥ-equivariant isomorphism with Par_WD. This needs §0.4's geometric degree and §1.1.
- **Good filtrations (§4.1).** Layers 4–6 depend on these.
