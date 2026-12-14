<!--tauceti-status:v1 {"roadmap":"ModpRepresentationsOfGL2OverLocalFields","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"quotient stability and V_l.adm in §0.1, the augmented Iwasawa algebra, smooth finite presentation, Shotton's coherence theorem, §0.6 residue fields, §§0.7–0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"e2febb483f07611ea6ad8ad2a42b8eb52a853ae80609594c2133f80e1134d372","roadmap":"ModpRepresentationsOfGL2OverLocalFields","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: ModpRepresentationsOfGL2OverLocalFields

This file documents the status of the ModpRepresentationsOfGL2OverLocalFields roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0 has begun, and it is partial. Most of torsion admissibility (§0.1) is in place, along with one direction of the finite-type criterion (§0.3) and the Hom base change half of §0.6. The augmented Iwasawa algebra, smooth finite presentation, Shotton's coherence theorem and all of Layers 1–9 have not begun.

### Named results

- **Torsion admissibility is admissibility in bounded torsion.** On a smooth representation killed by `a^n`, with `A/(a^n)` Artinian, torsion admissibility coincides with admissibility, meaning finitely generated invariants under every compact open subgroup. [`Representation.isTorsionAdmissible_iff_isAdmissible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/TorsionAdmissible.html#Representation.isTorsionAdmissible_iff_isAdmissible)
- **The cyclic criterion for local admissibility.** A smooth representation in which every vector is killed by a power of `a` is locally admissible exactly when every cyclic subrepresentation is torsion-admissible. [`Representation.isLocallyAdmissible_iff_forall_isTorsionAdmissible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/TorsionAdmissible.html#Representation.isLocallyAdmissible_iff_forall_isTorsionAdmissible)
- **Finite-type torsion representations are quotients of compact inductions.** Take a group with a compact open subgroup and coefficients in a Noetherian ring of dimension at most one. Then a smooth torsion representation of finite type is a quotient of a compact induction of a finite-length module on which a compact open subgroup acts trivially. This is the forward half of the first equivalence in §0.3. [`Representation.exists_compactInduction_surjective_isFiniteLength_of_isTorsion`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/FinitelyGenerated.html#Representation.exists_compactInduction_surjective_isFiniteLength_of_isTorsion)
- **Hom base change.** For a source finitely generated over the group algebra and a free commutative coefficient extension `L/K`, `L ⊗_K Hom_G(ρ, σ)` is the space of intertwiners between the base changes. Every field extension is free, so this is CDN23's Lemme 1.6 as §0.6 states it, and it is what Layer 9 needs from Layer 0. [`Representation.intertwiningMapBaseChangeEquivOfFree`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/BaseChange/Intertwiner.html#Representation.intertwiningMapBaseChangeEquivOfFree)
- **The universal property of compact induction from an open subgroup.** An intertwiner from a smooth representation of the subgroup into a restriction extends uniquely to the compact induction, by summing translates over cosets. [`Representation.IntertwiningMap.compactInductionLift_unique`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompactInduction.html#Representation.IntertwiningMap.compactInductionLift_unique)

### Notable definitions and infrastructure

- **Torsion admissibility**, [`Representation.IsTorsionAdmissible`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/TorsionAdmissible.html#Representation.IsTorsionAdmissible): `V^U[a^j]` has finite length for every compact open `U` and every `j`. Layer 4 relies on it, and Layer 2 is phrased in terms of it.
- **The compact-induction lift**, [`Representation.IntertwiningMap.compactInductionLift`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/CompactInduction.html#Representation.IntertwiningMap.compactInductionLift): this is the tool for building maps out of `c-Ind`, which every finite-presentation argument in §§0.3–0.5 needs.
- **Finite length from Artinian torsion**, [`TauCeti.isFiniteLength_of_isTorsionBySet`](https://taucetiproject.org/docs/TauCeti/RingTheory/Artinian/FiniteLength.html#TauCeti.isFiniteLength_of_isTorsionBySet): a finitely generated module killed by an ideal with Artinian quotient has finite length. This turns "finitely generated invariants" into "finite-length invariants" in bounded torsion.

### Roadmap coverage

Layer 0 is partial. Here is what is proved:

- from §0.1: the definition, the admissibility comparison, the neighbourhood-basis test, closure under subrepresentations and finite direct sums, and the cyclic criterion;
- from §0.3: the forward direction of "finite type iff quotient of one compact induction";
- from §0.6: Hom base change.

Here is what is still open in Layer 0:

- from §0.1: stability under quotients, the Pontryagin-dual criterion, and the locally admissible part `V_{l.adm}` with its injectives;
- from §0.6: the residue-field statement for admissible irreducibles;
- all of §0.2 and §§0.4–0.5, §0.7 and §0.8.

Layers 1–9 are untouched.

## The frontier

- **Finish §0.1.** Stability of torsion admissibility under quotients goes through the Pontryagin-dual criterion (`V^∨` finitely generated over `𝒪[[U]]`), so it needs noetherianity of `𝒪[[U]]` from NoncommutativeAndEquivariantIwasawa. `V_{l.adm}` and enough injectives in the locally admissible category also remain, and they need SmoothRepresentationsOfLocalGroups SR.0d.1.
- **The augmented Iwasawa algebra `𝒪⟨H⟩` (§0.2).** This has not been started. It covers the algebra structure on `𝒪[H] ⊗_{𝒪[U]} 𝒪[[U]]`, its independence of `U`, flatness, and the extension of the action to smooth torsion representations. Everything in §§0.3–0.5 beyond the result already proved depends on it.
- **Smooth finite presentation and Shotton's coherence theorem (§§0.3–0.5).** The next steps are to define `IsFinitelyPresented`, characterise it over `𝒪⟨H⟩`, prove the converse of the finite-type result in the roadmap's generality, and then prove that kernels between finitely presented representations of `GL₂(F)/ϖ^ℤ` are finitely presented. The coherence theorem also needs Åberg's coherence of amalgams and Ihara's amalgam decompositions.
- **Residue fields of irreducibles (§0.6, second half).** For an admissible irreducible `π` over a finite field, the targets are three: `End_H(π)` is a finite field `k′`; `π` is absolutely irreducible over `k′`; and `π ⊗ k̄` splits into pairwise non-isomorphic conjugates. Hom base change is now available as the input.
- **Layer 3 can start in parallel.** The second part needs from Layer 0 only torsion admissibility (for Layer 4) and Hom base change (for Layer 9), both now in place. Layer 3's weight coordinates, tame weight sets and Diamond modules are unblocked.
