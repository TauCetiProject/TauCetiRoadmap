<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"condensed parameters 0.2, Par_P and finite wild ramification in 0.3, Weil models 0.4, classical admissible parameters 0.5, and 0.7-0.9","state":"partial"},{"id":"Layer 1","remaining":"1.13 abstract, 1.14-1.15 only for units and GL(V); 1.1-1.11, scheme-level 1.14-1.15, 1.16-1.18 and very-good-characteristic invariant forms remain","state":"partial"},{"id":"Layer 2","remaining":"GL_n cases of 2.3-2.6; 2.7 lacks the coaction diagram, 2.9 the cocycle-invariant comparison; 2.1-2.2, 2.8, 2.10-2.16 and general reductive groups remain","state":"partial"},{"id":"Layer 3","remaining":"3.7 done and 3.1 lacks the rational trace-determinant bijection; 3.2-3.6 and 3.8-3.9 remain","state":"partial"},{"id":"Layer 4","remaining":"comodule cohomology, Shapiro's lemma and triangulated groundwork only; good filtrations 4.1 onward not begun","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"groundwork only: monoidal pullback of representations of powers and retracts of equivariant bundles","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 is done as abstract group theory, but none of it yet uses condensed coefficients or an actual local field. Layers 1–3 each have several milestones, most of them for GL_n, for units of a ring, or in functor-of-points form. Layers 4–6 have only groundwork, and no good filtration has been built.

### Named results

- **Semisimple equals completely reducible for GL_n**: a homomorphism ρ : G → GL_n(k) is a semisimple representation exactly when every parabolic containing its image has a Levi containing a conjugate of it ([`isSemisimpleRepresentation_ofGL_iff_exists_levi`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Semisimple.html#MonoidHom.isSemisimpleRepresentation_ofGL_iff_exists_levi)).
- **Closed orbits are semisimple representations**: over an infinite field, a conjugation orbit is Zariski closed exactly when the representation is semisimple ([`zariskiClosure_isClosed_conjugationOrbit_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Semisimple/ClosedOrbit.html#Representation.zariskiClosure_isClosed_conjugationOrbit_iff)).
- **The tame Weil–Deligne correspondence**: for units of a ring, pairs (u, F) with F u F⁻¹ = u^q and u quasi-unipotent correspond to triples (u₀, F, N), where u₀ has finite order and N is nilpotent, commutes with u₀ and satisfies F N F⁻¹ = qN. It is equivariant under conjugation and natural in the ring ([`tamePairEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Tame.html#TauCeti.tamePairEquiv)).
- **The section equivalence for crossed cocycles**: crossed cocycles for β ∘ η are the homomorphisms Γ → H ⋊ Q that lift η, and gauge corresponds to conjugation ([`semidirectHomEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Splitting.html#TauCeti.CrossedCocycle.semidirectHomEquiv)).
- **Pseudocharacters on a group algebra**: d-dimensional pseudocharacters on A[Γ] are exactly the functions on Γ that satisfy the pseudocharacter identities ([`pseudocharacterMonoidAlgebraEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Pseudocharacter/MonoidAlgebra.html#TauCeti.pseudocharacterMonoidAlgebraEquiv)).

### Notable definitions and infrastructure

- **Weil–Deligne parameters, two ways.** [Parameters in cocycle form](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Crossed.html#TauCeti.CrossedWeilDeligneParameter) carry gauge and change of coefficients, but they take the nilpotent cone and the scaling character as inputs. Raw parameters for GL(V) are [the representations with exponential monodromy](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Exponential.html#TauCeti.WeilDeligneParameter.expRepEquiv), and their morphisms are the intertwining maps. The [monodromy operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Nilpotent/QuasiUnipotent.html#Units.monodromy) m⁻¹ log(u^m) of a quasi-unipotent unit is the input that §1.15 will need.
- **Coordinates for cocycles.** On free groups, cocycles are [arbitrary families of generator values](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/FreeGroup.html#TauCeti.CrossedCocycle.freeGroupEquiv). For any Γ, the cocycle functor is [corepresented by a coequalizer](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Corepresentable.html#TauCeti.crossedCocycleFunctor.corepresentableByCoequalizer) of coproducts. The index category of marked tuples is [sifted](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/MarkedTuple.html#TauCeti.MarkedTuple.isSifted). The invariant-word algebra is the colimit over that category of the gauge-invariant functions on cocycles of free groups. These feed §§1.1, 2.7 and 2.9.
- **Rational cohomology of comodules.** This covers extension classes, enough injectives, the cobar resolution, [Shapiro's lemma](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Induced.html#BialgHom.cohomologyInducedIso) and the tensor identity. It also shows that invariants commute with change of coefficients when a certain cokernel is flat. Layers 4–5 will run on this.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and the group theory of §0.3 are done, and §§0.5–0.6 are done abstractly. A search found no relatively discrete coefficients, no Weil-group geometric degree, no Weil-centre theorem and no enhancement group S_ρ, so §0.2, §0.4 and §§0.7–0.9 are untouched.

**Layer 1 is partial.** §1.13 is done abstractly, and §1.12 has the coadjoint zero-fibre ideal. §§1.14–1.15 hold at the level of units of a ring and of GL(V) parameters. Their scheme-level statements are still missing: the nilpotent cone as the unipotent variety, and the Ĥ-equivariant isomorphism with Par_WD. Nothing for §§1.1–1.11 or §§1.16–1.18 is complete.

**Layer 2 is partial.** It has the GL_n, Q = 1 cases of §§2.3–2.6, including Levi semisimplification. §2.7 has siftedness and corepresentability but no coordinate diagram with gauge coactions. §2.9 has its colimit in functor-of-points form. §§2.1–2.2, §2.8 and §§2.10–2.16 are not done.

**Layer 3 is partial.** It has §3.7 and the pseudocharacter and determinant input to §3.1, but not the rational trace–determinant bijection.

**Layers 4–6 are untouched.** The groundwork for them includes comodule cohomology, the ghost lemma, monoidal pullback of representations of powers Gⁿ, and retracts of equivariant bundles over linearly reductive groups.

## The frontier

- **The twisted coordinate diagram and the excursion comparison (§§2.7, 2.9).** Two pieces remain: carry the invariant-function colimit over to the coordinate rings O(Ĥⁿ) with their gauge coactions, and build the map Exc(Γ, Ĥ) → O(Z¹(Γ, Ĥ))^Ĥ.
- **Scheme-level monodromy (§§1.14–1.15).** Through a faithful embedding of Ĥ, identify the nilpotent cone with the unipotent variety. Then prove quasi-unipotence for the universal finite-wild cocycle and the equivariant isomorphism with Par_WD. This needs §0.4 and §1.1.
- **Condensed L-parameters (§0.2).** Relatively discrete coefficients are still the main blocker for the finite-wild pieces of §0.3, for §0.4 and for §1.1.
- **Complete reducibility beyond GL_n (§§2.3–2.5).** This needs strong reductivity, R-parabolics for generalized reductive groups, and semisimple parameters into Ĥ ⋊ Q.
- **Good filtrations (§4.1).** Layers 4–6 depend on these.
