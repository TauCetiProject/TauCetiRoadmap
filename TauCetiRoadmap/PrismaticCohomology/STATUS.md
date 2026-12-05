<!--tauceti-status:v1 {"roadmap":"PrismaticCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cofree Witt delta-ring W(R), perfect delta-rings as Witt vectors, PD and prismatic envelopes, q-de Rham and Breuil-Kisin prisms, torsion bounds","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"b6e93e7ffb5cec2e1fea7fad9f9f9db0097dfa4204463b55383d1aff9b1423d3","roadmap":"PrismaticCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PrismaticCohomology

This file documents the status of the PrismaticCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well under way. The integral δ-ring algebra is largely done: Frobenius lifts, quotients, localization, completion, Witt sections and free δ-rings. Prisms have their maps, rigidity, orientations and crystalline examples. The Witt and perfect theory, PD envelopes and prismatic envelopes are still missing. Layers 1 and 2, prismatic cohomology itself and its animated extension, have not begun.

### Named results

- **The free δ-ring and its flat Frobenius**: the polynomial ring in the variables x_{s,n} with δ(x_{s,n}) = x_{s,n+1} is the [free δ-ring](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.lift) on a set, and its Frobenius is [faithfully flat](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.faithfullyFlat_frobenius) (Bhatt–Scholze Lemma 2.11), with no p-torsion-freeness assumed anywhere.
- **δ-structures extend along localizations**: a δ-structure [extends uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Localization.html#TauCeti.DeltaRing.existsUnique_isDeltaMap_algebraMap_iff) to a localization at S exactly when φ(s) becomes a unit for every s in S (Lemma 2.15).
- **δ-structures on adic completions**: for an ideal I containing p, δ sends I^{n+1} into I^n, so the δ-structure passes to the [I-adic completion](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Completion.html#TauCeti.DeltaRing.adicCompletion), [uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Completion.html#TauCeti.DeltaRing.eq_adicCompletion) when I is finitely generated (Lemma 2.17).
- **δ-structures are Witt sections**: over any commutative ring, δ-structures [correspond](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittSection.html#TauCeti.DeltaRing.equivWittSection) to ring sections of the zeroth coordinate W₂(A) → A. When p is a nonzerodivisor they also [correspond to Frobenius lifts](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Basic.html#TauCeti.DeltaRing.equivFrobeniusLift).
- **Rigidity of maps of prisms**: a map of prisms (A, I) → (B, J) [has IB = J](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.map_ideal_eq). [Conversely](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.exists_ideal_eq_map_iff), a complete δ-A-algebra with no I-torsion gives the [extended prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.baseChange) (B, IB) (Lemma 3.5).

### Notable definitions and infrastructure

- The [δ-stabilization](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Quotient.html#TauCeti.DeltaRing.deltaStabilization) of an ideal, whose quotient is the [universal δ-ring](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Quotient.html#TauCeti.DeltaRing.deltaStabilizationLiftEquiv) in which the ideal vanishes. This is how envelopes will be cut out of free δ-algebras.
- The [category of prisms](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Category.html#TauCeti.PrismCat), with isomorphisms detected by bijectivity, together with [orientations](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Orientation.html#TauCeti.Prism.Orientation) and flat and faithfully flat maps of prisms. These are the ingredients from which the sites of Layer 1 will be built.
- The [q-de Rham δ-structure](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDeRham.html#TauCeti.DeltaRing.qDeRham) on ℤ_p⟦q − 1⟧, with [p]_q [distinguished](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDeRham.html#TauCeti.DeltaRing.isDistinguished_qInteger_qDeRham), and the general Frobenius lifts on power series rings that underlie it and the Breuil–Kisin case.

### Roadmap coverage

Layer 0 is partial. Done or substantially done:
- the integral delta algebra and its integer and square-zero tests (§§0.1–0.15), including the example of two δ-structures with the same Frobenius;
- Witt sections (§§0.16–0.21);
- localization (§§0.22–0.28);
- ideal continuity and completion (§§0.29–0.39);
- δ-ideals and universal quotients (§§0.47–0.54);
- the free half of §0.55;
- maps of prisms with the bounded, orientable and crystalline classes (§0.73);
- the rigidity lemma.

The standard prisms are only partly there. (ℤ_p, (p)) and (W(k), (p)) for perfect k are crystalline prisms. The q-de Rham ring has its δ-structure and a distinguished [p]_q, but it is not assembled as a prism, and Breuil–Kisin has only its Eisenstein element. The following are not established here:
- the radical-target and p-local integer statements (§§0.40–0.46);
- the cofree Witt δ-ring W(R) for arbitrary R (§0.56);
- simplicial δ-rings (§0.60);
- the theory of distinguished elements and perfect δ-rings (§§0.61–0.67);
- PD envelopes (§§0.68–0.71);
- the universal oriented prism (§0.78);
- torsion bounds (§§0.79–0.92);
- general envelopes over orientable prisms (§0.93).

Layers 1 and 2 are untouched: the library has no relative prismatic site, no prismatic cohomology complex and no perfectoidization.

## The frontier

- **The cofree Witt δ-ring**: put the δ-structure on W(R) for every commutative ring R, so that δ-maps into W(R) correspond to ring maps into R (§0.56). Only perfect k of characteristic p is covered now.
- **Perfect δ-rings are Witt vectors**: show that a perfect, p-adically complete δ-ring A is W(A/p) (§0.65). This needs the cofree statement above.
- **The q-de Rham and Breuil–Kisin prisms**: the δ-structures and distinguished generators are in place. What remains is to supply derived completeness and package them as bounded, orientable prisms (§§0.74–0.77).
- **Envelopes over orientable prisms**: prove the existence of the universal prism under a δ-A-pair (B, J) (§0.93), using δ-stabilization and free δ-algebras. PD envelopes as δ-envelopes (§§0.68–0.71) feed the crystalline comparison.
- **The relative prismatic site**: begin Layer 1 by defining bounded prisms over (A, I) with a map from X and the complexes Δ_{X/A}. This waits on the envelope and completeness material above.
