<!--tauceti-status:v1 {"roadmap":"MappingClassGroupsAndCanonicalRepresentations","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"standard presentation, punctured Dehn-Nielsen-Baer, pure Birman sequence, capping, finite abelianization in genus at least two","state":"partial"},{"id":"Layer 1","remaining":"degree-two filtration, the constancy criterion of 1.3, representation schemes 1.4, Jordan identity assembly","state":"partial"},{"id":"Layer 2","remaining":"remaining 2.1 bullets, versal families, Teichmuller uniformization, moduli comparison, fibral finite-orbit monodromy","state":"partial"},{"id":"Layer 3","remaining":"irreducible constituents and socle, transfer to surface fundamental groups, projective local system on a finite etale cover","state":"partial"},{"id":"Layer 4","remaining":"pointed etale killing, fibre-prescribed and versal linear lifting, the relative unitary decomposition","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"Nielsen generation of Aut(F_N) for N at least 2, socle splitting, the finiteness theorems 9.3 and 9.7, the Nielsen-tuple criterion","state":"partial"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","remaining":"Morita and augmentation-ideal extensions, rank-two examples, large-rank semisimple examples, small free groups, rigid local systems","state":"partial"}],"readme_sha":"e860836610ccfdf739a5c8c146b7c4a49f7d606898a89c78cf8fbb73af207ae8","roadmap":"MappingClassGroupsAndCanonicalRepresentations","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: MappingClassGroupsAndCanonicalRepresentations

This file documents the status of the MappingClassGroupsAndCanonicalRepresentations roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group-cohomological toolkit of Layer 1 is the most advanced part of the roadmap. Low-degree Hochschild–Serre and central-isogeny lifting are proved, and first-order deformation theory has started. Rank-one finiteness holds for the presented surface group, and the first piece of Layer 4 has landed. No layer is complete. The moduli-theoretic and Hodge-theoretic core (versal families, Layers 5–8) and the arithmetic layers have not begun.

### Named results

- **Rank-one finiteness** — in positive genus, a character of `S⁺(g, m)` whose class has finite orbit under the pure mapping class group has finite image ([`finite_range_of_hasFiniteConjugacyOrbitUnder`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SurfaceGroup/PureMappingClass/Character.html#TauCeti.SurfaceGroup.Orientable.finite_range_of_hasFiniteConjugacyOrbitUnder)). Genus zero is shown to be a genuine exception.
- **The central-isogeny lifting obstruction** — a homomorphism `q : G → PGL_r` lifts to the group `G_D` of matrices with determinant in `D` exactly when a class `o_D(q) ∈ H²(G, μ_D)` vanishes ([`detLiftObstruction_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ProjectiveRepresentation/PGL/CentralIsogeny.html#TauCeti.detLiftObstruction_eq_zero_iff)). The class is natural under pullback, and in the Schur multiplier it [maps to the class of the projective representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ProjectiveRepresentation/PGL/CentralIsogeny/SchurMultiplier.html#TauCeti.map_detLiftObstruction_eq_cohomologyClass).
- **Lifting with prescribed restriction** — for a discrete group and a normal subgroup `N`, some lift of `q` restricts to a given equivariant `ρ_N` exactly when the transgression of the comparison character vanishes ([`exists_detSubgroup_lift_restrict_eq_iff_discreteTransgression_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ProjectiveRepresentation/PGL/CentralIsogeny/PrescribedRestriction.html#TauCeti.exists_detSubgroup_lift_restrict_eq_iff_discreteTransgression_eq_zero)).
- **First-order deformations and `H¹`** — when the rank is invertible, constant-determinant deformations of `ρ` to the dual numbers are in natural bijection with `H¹(G, ad⁰ ρ)` ([`constDetEquivH1`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/FirstOrder.html#TauCeti.DualNumberDeformation.constDetEquivH1)). Landesman–Litt's [Lemma 3.1.2](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/FirstOrder.html#TauCeti.DualNumberDeformation.restrict_subtype_eq_mk_const) on restriction to a normal subgroup follows.
- **Irreducible normal restriction** — if `ρ` has finite determinant and restricts irreducibly to a normal subgroup, then finite image ([`finite_range_iff_finite_range_det`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/NormalRestriction.html#Representation.finite_range_iff_finite_range_det)) and unitarity ([`isUnitary_iff_forall_norm_det_eq_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Unitary/NormalRestriction.html#ContRepresentation.isUnitary_iff_forall_norm_det_eq_one)) pass from the subgroup to the whole group.

### Notable definitions and infrastructure

- [The algebraic pure mapping class group](https://taucetiproject.org/docs/TauCeti/GroupTheory/SurfaceGroup/PureMappingClass.html#TauCeti.SurfaceGroup.Orientable.pureMappingClassAut) is the group of automorphisms of `S⁺(g, m)` that send each peripheral loop to a conjugate. The headline statements use it. A separate [group of automorphisms of `π₁` of an actual punctured surface](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Puncture/FiniteOrbit.html#TauCeti.PuncturedSurface.mappingClassAut) now carries the finite-orbit predicate on the topological side. Nothing yet identifies the two.
- [The transgression of a discrete group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/DiscreteTransgression.html#TauCeti.ContCohomology.discreteTransgression) extends the profinite construction to the infinite discrete groups the roadmap needs.
- [The lifting obstruction of a central extension](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/LiftObstruction.html#GroupExtension.liftObstruction) is the class in `H²` of the pullback extension. It reduces any lifting problem through a central kernel to cohomology.

### Roadmap coverage

Layers 0–4, 9 and 12 are partial. Layers 5–8, 10 and 11 are untouched.

- **Layer 1.**
  - §1.1 is proved except for the degree-two filtration.
  - §1.2 is proved together with all three of its checks, over any coefficient ring whose units have all roots.
  - §1.3 has the first-order bijections and Lemma 3.1.2, the truncated derivative `d_n`, and the power-series counterexample. The constancy criterion itself is missing.
  - §1.4 is missing.
  - §1.5 lacks only the assembly with Jordan's bound; Waterhouse's two-generation theorem and the power-commutator identity are proved.
- **Layer 0.** The algebraic pure mapping class group and its twists are in place. The standard presentation, punctured Dehn–Nielsen–Baer, the pure Birman sequence, capping and finite abelianization are missing.
- **Layer 2.**
  - From §2.1: determinant and exterior-power closure, and the agreement of pure and full mapping-class finite orbits on punctured surfaces.
  - §§2.2–2.7 are missing.
- **Layer 3.** Closure under sums, duals and tensors, point-pushing restriction in normal-subgroup form, rank-one finiteness and the group-theoretic canonical projective extension are proved. Socle, constituents and local-system realization are missing.
- **Layer 4.** Only §4.4 has landed.
- **Layer 9.** Only the Nielsen-generation groundwork has landed.
- **Layer 12.** §12.1, the abelianization unipotent example, is done.

## The frontier

- **The constancy criterion (§1.3).** The first-order bijection, Lemma 3.1.2 and `d_n` are all in place. What remains is the main argument: conjugating `ρ_∞` to a constant representation over `ℂ[[t]]` by a convergent product of compatible corrections `id + C tⁿ/n`.
- **Nielsen's theorem in rank at least two.** The [elementary Nielsen subgroup](https://taucetiproject.org/docs/TauCeti/GroupTheory/FreeGroup/Nielsen/Generators.html#TauCeti.FreeGroup.closure_nielsenGenerators_eq) is generated by the four moves. It still has to be shown that this subgroup is all of `Aut(F_N)`.
- **The standard presentation and punctured Dehn–Nielsen–Baer (§§0.1–0.2).** These would identify the presented group's mapping class group with the actual-surface one. Until then, rank-one finiteness stays a statement about `S⁺(g, m)`.
- **Representation schemes (§1.4) and the degree-two filtration (§1.1).** The rest of Layer 1; §1.4 needs LanglandsParameterStacks §2.2 and ArithmeticGaloisRepresentations §1.11.
- **Punctured étale-versal families (§§2.2–2.7).** These need the moduli stack `M_{g,n}` and its Teichmüller uniformization. The rest of Layer 3 and Layer 4, and everything after them, wait on them.
