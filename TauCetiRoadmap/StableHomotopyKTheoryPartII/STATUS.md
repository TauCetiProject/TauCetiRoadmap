<!--tauceti-status:v1 {"roadmap":"StableHomotopyKTheoryPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"the uniform direct-sum part of §3.1, truncated Tate functors (§3.2), the arbitrary-dimensional HF_p case (§3.3) and bounded-below Segal (§3.4)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"516d16a6ac20c66fb52de84f9729b5f0c4bef3b2cb11f12590a96bd370ae0466","roadmap":"StableHomotopyKTheoryPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: StableHomotopyKTheoryPartII

This file documents the status of the StableHomotopyKTheoryPartII roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the combinatorial entry point of Layer 3 is in place: finite cofiltered systems with finite limit are pro-constant, for sets and for finite groups. The spectral part of Layer 3, including the generalized Segal conjecture itself, has not begun. This is the roadmap's first report, so nothing is established here about Layers 1, 2 and 4–8.

### Named results

- **Pro-constancy of finite systems with finite limit** — if a cofiltered diagram of finite sets has a finite limit, then the constant pro-set on that limit is isomorphic to the pro-set the diagram presents, with no surjectivity assumed on the transitions. This is Nikolaus–Scholze Lemma III.1.8 and the main statement of §3.1 ([isIso_lift_mapCone_of_finite](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite)).
- **The same for finite groups** — the comparison is an isomorphism of pro-groups. There are matching versions for commutative, additive and abelian groups, and the abelian one is the form §3.3 will consume ([isIso_lift_mapCone_of_finite_grpCat](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite_grpCat), [isIso_lift_mapCone_of_finite_addCommGrpCat](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/FiniteSystem.html#TauCeti.Pro.isIso_lift_mapCone_of_finite_addCommGrpCat)).
- **The pro-isomorphism criterion** — the comparison from a constant pro-object to a cofiltered diagram is an isomorphism exactly when some leg of the cone has a retraction that inverts the legs up to transition maps. Functors preserve the criterion and fully faithful functors reflect it ([isIso_lift_mapCone_iff](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Pro/Hom.html#TauCeti.Pro.isIso_lift_mapCone_iff)).
- **Eventual injectivity** — if a cofiltered system has finitely many sections, then projecting them to every sufficiently late stage is injective. A companion result says the eventual range at each stage is the image of the sections ([eventually_injective_eval_section](https://taucetiproject.org/docs/TauCeti/CategoryTheory/CofilteredSystem.html#CategoryTheory.Functor.eventually_injective_eval_section), [eventualRange_eq_range_eval_section](https://taucetiproject.org/docs/TauCeti/CategoryTheory/CofilteredSystem.html#CategoryTheory.Functor.eventualRange_eq_range_eval_section)).

### Notable definitions and infrastructure

- **The deletion tower** — the tower of bit strings {0,1}ⁿ with the maps that drop the last bits. Its limit is the set of infinite bit sequences ([deletionTowerSectionsEquiv](https://taucetiproject.org/docs/TauCeti/Examples/CategoryTheory/CofilteredSystem.html#TauCeti.FiniteTowerExamples.deletionTowerSectionsEquiv)), and no projection from that limit is injective. It is the roadmap's check that finite stages alone are not enough. The non-surjective tower {a,b} ← {a} ← ⋯ is also formalized ([boolTower](https://taucetiproject.org/docs/TauCeti/Examples/CategoryTheory/CofilteredSystem.html#TauCeti.FiniteTowerExamples.boolTower)).

### Roadmap coverage

- **Layer 3 (partial).** §3.1 is done for sets and finite groups, except for its uniform statement about direct sums of copies of one comparison.
- **Layer 3, not started.** §3.2 (truncated tensor Tate functors), §3.3 (the arbitrary-dimensional H𝔽_p case) and §3.4 (the bounded-below generalized Segal conjecture) have nothing yet.
- **Layers 1, 2 and 4–8 (unassessed).** These are the cyclic coefficients and Greenlees towers, the Singer construction and finite-type Segal, the Weyl refinements and degree-zero Frobenius, representation twists, Steenrod components, the KU Frobenius with the boundedness counterexamples, and free-loop Segal. Nothing for them appears in the material available to this first report, which does not establish whether they are untouched.

## The frontier

- **Uniform direct sums of the finite-tower comparison** — this is the last part of §3.1: a direct sum of copies of the same pro-abelian-group comparison stays pro-constant because one stabilization index serves every copy. §3.3 relies on it for vector spaces of arbitrary, including uncountable, dimension.
- **Cyclic coefficients and the Greenlees-tower spectral sequence (Layer 1)** — this is the start of the build. It fixes the cyclic and Weyl conventions and passes the supplied Tate spectral sequence to continuous mod-p homology. It depends on operation algebras and Tate spectral sequences from TangentialBordism and KTheoryFiniteLocalFields.
- **Truncated tensor Tate functors (§3.2)** — these are T_p^((n)), together with their limit comparison, their preservation of arbitrary direct sums at a fixed truncation, and the finiteness of π_i T_p^((n))(H𝔽_p). They need the spectral Tate diagonal from AInfCohomology and the finite-action Tate machinery from BordismFormalGroups.
- **Finite-type Segal (Layer 2, §2.7)** — this needs the Singer construction, its Tor-equivalence and the Adams spectral sequence for inverse limits. It is a direct input to §3.3.
- **The bounded-below generalized Segal conjecture (§3.4)** — this is the first summit. It needs §3.3 plus derived p-completion and mod-p detection from GeneralizedCohomology and StableHomotopyKTheory.
