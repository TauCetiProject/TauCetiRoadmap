<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"ef272ccffc9299f75d34d137386671a44f2374dc","ts":"2026-12-21T04:36:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"condensed parameters 0.2, Par_P and finite wild ramification in 0.3, Weil models 0.4, classical admissible parameters 0.5, and 0.7-0.9","state":"partial"},{"id":"Layer 1","remaining":"1.13 done abstractly and 1.12 has the zero-fibre ideal; 1.1-1.11, 1.14-1.18 and very-good-characteristic invariant forms and restriction remain","state":"partial"},{"id":"Layer 2","remaining":"GL_n cases of 2.3-2.6 only; strong reductivity, generalized reductive groups, semisimple L-parameters, 2.7 twisted diagram and 2.8-2.16 remain","state":"partial"},{"id":"Layer 3","remaining":"3.7 done and 3.1 lacks the rational trace-determinant bijection; 3.2-3.6 and 3.8-3.9 remain","state":"partial"},{"id":"Layer 4","remaining":"comodule cohomology and triangulated groundwork only; good filtrations 4.1 onward not begun","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"ef272ccffc9299f75d34d137386671a44f2374dc"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `ef272cc` (2026-12-21T04:36:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 is done as abstract group theory (§0.1, §0.3, §0.5–0.6), but nothing in it uses condensed coefficients or an actual local field yet. Layers 1–3 each have some milestones: §1.13 in abstract form, the GL_n cases of §§2.3–2.6, and the group-algebra trace adapter §3.7. Layers 4–6 have groundwork only.

### Named results

- **Semisimple equals completely reducible for GL_n**: a homomorphism ρ : G → GL_n(k) is a semisimple representation exactly when every parabolic containing its image has a Levi containing a conjugate of it ([`isSemisimpleRepresentation_ofGL_iff_exists_levi`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Semisimple.html#MonoidHom.isSemisimpleRepresentation_ofGL_iff_exists_levi)).
- **Levi semisimplification for GL_n**: every representation has a semisimple limit along some cocharacter ([`exists_isSemisimpleRepresentation_limit`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Semisimplification.html#MonoidHom.exists_isSemisimpleRepresentation_limit)), and that limit is [unique up to conjugation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Dynamic/Charpoly.html#TauCeti.GeneralLinear.exists_conj_eq_of_limit).
- **Closed orbits are semisimple representations**: over an infinite field, a conjugation orbit is Zariski closed exactly when the representation is semisimple ([`zariskiClosure_isClosed_conjugationOrbit_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Semisimple/ClosedOrbit.html#Representation.zariskiClosure_isClosed_conjugationOrbit_iff)).
- **The section equivalence for crossed cocycles**: crossed cocycles for β ∘ η are the homomorphisms Γ → H ⋊ Q that lift η, and gauge corresponds to conjugation ([`semidirectHomEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Splitting.html#TauCeti.CrossedCocycle.semidirectHomEquiv)). Inflation and descent identify cocycles of Γ ⧸ P with cocycles of Γ that are trivial on P ([`inflateEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Inflation.html#TauCeti.CrossedCocycle.inflateEquiv)).
- **Pseudocharacters on a group algebra**: restriction and linear extension are inverse bijections between d-dimensional pseudocharacters on A[Γ] and functions on Γ that satisfy the pseudocharacter identities ([`pseudocharacterMonoidAlgebraEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Pseudocharacter/MonoidAlgebra.html#TauCeti.pseudocharacterMonoidAlgebraEquiv)).

### Notable definitions and infrastructure

- **Weil–Deligne parameters in cocycle form** ([`CrossedWeilDeligneParameter`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Crossed.html#TauCeti.CrossedWeilDeligneParameter)) are pairs (c, N), with gauge (h·c, Ad h N), change of coefficients, the monodromy-zero parameter of a cocycle, and a comparison with raw parameters for GL(V). The cone and the scaling character are parameters of the definition.
- **Coordinates for cocycles**: on free groups, cocycles are [arbitrary families of generator values](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/FreeGroup.html#TauCeti.CrossedCocycle.freeGroupEquiv). There are also [word maps](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/WordMap.html#MonoidHom.wordMap), descriptions on [presented groups](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Presented.html#TauCeti.CrossedCocycle.presentedGroupEquiv) and the [discrete tame group](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Tame.html#TauCeti.CrossedCocycle.tameEquiv), [Hopf word evaluation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Hopf/WordEvaluation.html#TauCeti.HopfAlgebra.wordEvalAlgHom), and the [invariant-word algebra](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/InvariantWordPresentation.html#TauCeti.InvariantWordAlgebra). These are the set-level and algebraic inputs to §1.1, §2.7 and §2.10.
- **Rational cohomology of comodules**: the tree has [extension classes that vanish exactly on split extensions](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Cohomology/Extension.html#CategoryTheory.ShortComplex.ShortExact.extensionClass_eq_zero_iff), injectives stable under tensor product, dimension shifting, and [agreement with group cohomology for constant groups](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/ConstantGroup/Cohomology.html#Rep.cohomologyIsoGroupCohomology). Layer 4 will need this.

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.3's group theory are done, and so are §0.5–0.6 in abstract form. No relatively discrete coefficients, geometric degree, Weil-centre theorem or enhancement group S_ρ was found, so §0.2, §0.4 and §0.7–0.9 are untouched.

**Layer 1 is partial.** §1.13 is done abstractly. §1.12 has the coadjoint zero-fibre ideal. The tree has Chevalley restriction in the Lie-algebra form S(L)^L ≅ S(H)^W, but not invariant forms or restriction in very good positive characteristic. There is groundwork for §§1.2–1.4: [the trivial locus of an invertible-order homomorphism is clopen](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/IdentityLocus.html#MonoidHom.isClopen_zeroLocus_iSup_identityIdeal), H¹ of the tame group is computed with field coefficients, and twisted inertia has a dimension bound. None of these milestones is complete.

**Layer 2 is partial.** It has the GL_n, Q = 1 forms of §§2.3–2.6. Strong reductivity, generalized reductive groups, semisimple L-parameters, the twisted diagram of §2.7 and the excursion algebra are absent.

**Layer 3 is partial.** It has §3.7 and the pseudocharacter and determinant input of §3.1, but no rational trace–determinant bijection. §§3.2–3.6 and 3.8–3.9 have not started.

**Layers 4, 5 and 6 are untouched.** Their groundwork includes comodule cohomology, the ghost lemma, compact objects in triangulated categories, and norm-one tuples for §4.13. No good filtration has been found.

## The frontier

- **The twisted coordinate diagram (§2.7)**: lift the word maps and Hopf word evaluation to the diagram O(Ĥⁿ) with twisted conjugation, prove compatibility with gauge coactions, and prove siftedness. After that, the excursion algebra of §2.9 is a colimit of invariants.
- **Complete reducibility beyond GL_n (§§2.3–2.5)**: strong reductivity, R-parabolics for generalized reductive groups, and semisimple parameters into Ĥ ⋊ Q.
- **Condensed L-parameters (§0.2)**: relatively discrete coefficients. This is still the main blocker for §0.3's finite-wild pieces, §0.4 and §1.1.
- **Concrete Weil–Deligne parameters (§1.13)**: instantiate the abstract definition with the scheme-theoretic nilpotent cone of Lie(Ĥ) ⊗ Λ and the geometric degree, which needs §0.4.
- **The rational trace–determinant bijection (§3.1)**: this, together with §2.10, opens §3.2's projected pseudocharacters.
