<!--tauceti-status:v1 {"roadmap":"ModpRepresentationsOfGL2OverLocalFields","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 quotients and V_l.adm; the algebra 𝒪⟨H⟩ (§0.2); finite-index invariance (§§0.3–0.4); Shotton coherence (§0.5); absolute irreducibility (§0.6); §§0.7–0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"570d82cef073039eed74e7469435e91dd02193d2ef2ba48e2b245fde11418a92","roadmap":"ModpRepresentationsOfGL2OverLocalFields","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: ModpRepresentationsOfGL2OverLocalFields

This file documents the status of the ModpRepresentationsOfGL2OverLocalFields roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun, and it is partial. Done so far: most of torsion admissibility (§0.1), smooth finite presentation with the finite-type criterion (§0.3), the exact-sequence calculus apart from finite index (§0.4), Hom base change, and finiteness of the endomorphism field (§0.6). Not begun: the augmented Iwasawa algebra, Shotton's coherence theorem, §§0.7–0.8 and all of Layers 1–9.

### Named results

- **The exact-sequence calculus for finite presentation.** Over a Noetherian ring, extensions of finitely presented representations are finitely presented. A surjection of finite type onto a finitely presented representation has a kernel of finite type. Quotients by subrepresentations of finite type stay finitely presented. (CDN23, Proposition 1.2). [`Representation.IsFinitelyPresented.of_exact`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/FinitelyPresented/Exact.html#Representation.IsFinitelyPresented.of_exact), [`Representation.IsFinitelyPresented.finite_asModule_ker`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/FinitelyPresented/Exact.html#Representation.IsFinitelyPresented.finite_asModule_ker)
- **The finite-type criterion.** Take a group with a compact open subgroup and a smooth representation whose finitely generated submodules have finite length, for instance a torsion one over a Noetherian ring of dimension at most one. It is finitely generated over the group algebra exactly when it is a quotient of one compact induction of a finite-length module. [`Representation.finite_asModule_iff_exists_compactInduction_surjective`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/FinitelyGenerated.html#Representation.finite_asModule_iff_exists_compactInduction_surjective)
- **The endomorphism field of an irreducible admissible representation.** Over a finite field, `End_G(π)` of an irreducible admissible `π` is a field, and it is finite because only finitely many intertwiners reach an admissible representation. (CDN23, Lemme 1.7, first part). [`Representation.IsIrreducible.isField_intertwiningMap_self_of_isAdmissible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Admissible/IntertwiningMap.html#Representation.IsIrreducible.isField_intertwiningMap_self_of_isAdmissible)
- **Hom base change.** Let the source be finitely generated over the group algebra and let `L/K` be a free commutative extension. Then `L ⊗_K Hom_G(ρ, σ)` is the space of intertwiners between the base changes (CDN23, Lemme 1.6). [`Representation.intertwiningMapBaseChangeEquivOfFree`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/BaseChange/Intertwiner.html#Representation.intertwiningMapBaseChangeEquivOfFree)
- **Torsion admissibility is admissibility in bounded torsion.** Take a smooth representation killed by `a^n`, with `A/(a^n)` Artinian. On it, torsion admissibility is the same as having finitely generated invariants under every compact open subgroup. [`Representation.isTorsionAdmissible_iff_isAdmissible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/TorsionAdmissible.html#Representation.isTorsionAdmissible_iff_isAdmissible)

### Notable definitions and infrastructure

- **Smooth finite presentation**, [`Representation.IsFinitelyPresented`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/FinitelyPresented.html#Representation.IsFinitelyPresented). A representation is finitely presented when it is a cokernel of a map between compact inductions of finite-length smooth representations from compact open subgroups. Equivalently, it is [a quotient of one such induction by a subrepresentation of finite type](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/FinitelyPresented.html#Representation.isFinitelyPresented_iff_exists_surjective_finite_asModule_ker).
- **The completed-group-algebra action**, [`Representation.completedGroupAlgebraModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompletedGroupAlgebra.html#Representation.completedGroupAlgebraModule). It makes any representation in which each vector is fixed by an open normal subgroup an `R[[Γ]]`-module, acting through finite levels. This supplies the `𝒪[[U]]`-action that §0.2 assembles and that `𝒪⟨H⟩` will extend.
- **Torsion admissibility**, [`Representation.IsTorsionAdmissible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/TorsionAdmissible.html#Representation.IsTorsionAdmissible): every `V^U[a^j]` has finite length. Layers 2 and 4 are phrased in it.

### Roadmap coverage

Layer 0 is partial.
- **§0.1.** The definitions, the comparison with admissibility, the basis test, closure under subrepresentations and finite sums, and the cyclic criterion are proved. Still missing: stability under quotients, the Pontryagin-dual criterion, and `V_{l.adm}` with enough injectives.
- **§0.2.** Only the `𝒪[[U]]`-action on smooth representations of compact groups exists. The algebra `𝒪⟨H⟩`, its comparison isomorphisms and its flatness do not.
- **§0.3.** The definition and the finite-type criterion are proved. The `𝒪⟨H⟩`-module characterisations and finite-index invariance are missing.
- **§0.4.** All four exact-sequence assertions are proved over a Noetherian ring. The finite-index transfer is missing.
- **§0.6.** Hom base change and "`End(π)` is a finite field" are proved. Absolute irreducibility and the splitting over `k̄` are missing.
- **§0.5, §0.7, §0.8.** Not begun; the tree has no coherence, amalgam or obstruction-space results.

Layers 1–9 are untouched: searches for their targets, such as Gelfand–Kirillov dimension or extension-graph coordinates, find nothing.

## The frontier

- **The augmented Iwasawa algebra `𝒪⟨H⟩` (§0.2).** What remains is the algebra structure on `𝒪[H] ⊗_{𝒪[U]} 𝒪[[U]]`, its independence of `U`, its flatness, and the extension of the action from `𝒪[[U]]` to `𝒪⟨H⟩`. It blocks the `𝒪⟨H⟩` half of §0.3 and §0.5, and it needs NoncommutativeAndEquivariantIwasawa §0.3.
- **Finite-index invariance (§§0.3–0.4).** The target is that finite type and finite presentation can be checked after restriction to a finite-index open subgroup.
- **Residue fields of irreducibles (§0.6, rest).** Over `k′ = End(π)`, show that `π` is absolutely irreducible and that `π ⊗_k k̄` is the sum of pairwise non-isomorphic conjugates. Hom base change and the finite endomorphism field are the inputs, and both are in place.
- **Shotton's coherence theorem (§0.5).** The target is that kernels of maps between finitely presented representations of `GL₂(F)/ϖ^ℤ` are finitely presented. It needs §0.2, noetherianity of `𝒪[[U]]`, Åberg's coherence of amalgams and Ihara's decompositions.
- **Finish §0.1, and Layer 3 in parallel.** Quotient stability goes through the Pontryagin-dual criterion. `V_{l.adm}` needs SmoothRepresentationsOfLocalGroups SR.0d.1. Layer 3 needs nothing missing from Layer 0.
