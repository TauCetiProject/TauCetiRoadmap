<!--tauceti-status:v1 {"roadmap":"PrismaticCohomology","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cofree Witt delta-ring W(R), Witt reconstruction of perfect delta-rings, universal oriented prism, PD and prismatic envelopes, torsion bounds","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"b6e93e7ffb5cec2e1fea7fad9f9f9db0097dfa4204463b55383d1aff9b1423d3","roadmap":"PrismaticCohomology","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: PrismaticCohomology

This file documents the status of the PrismaticCohomology roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well advanced. The integral δ-ring algebra, the standard examples of prisms and much of the theory of perfect δ-rings are in place. Still missing from it are the cofree Witt δ-ring, Witt reconstruction of perfect δ-rings, the universal oriented prism, envelopes and torsion bounds. Layers 1 and 2, prismatic cohomology itself and its animated extension, have not begun.

### Named results

- **The Breuil–Kisin and q-de Rham prisms**: (W(k)⟦u⟧, (E)) for an Eisenstein polynomial E over a perfect field k is a [bounded, orientable, transversal prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BreuilKisin/Prism.html#TauCeti.Prism.breuilKisin), and so is [(ℤ_p⟦q − 1⟧, ([p]_q))](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/QDeRham.html#TauCeti.Prism.qDeRham), whose ideal is [not (q − 1)](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/QDeRham.html#TauCeti.Prism.ideal_ne_span_X_qDeRham) (Bhatt–Scholze Example 2.20).
- **The free δ-ring and its flat Frobenius**: the polynomial ring in the variables x_{s,n} with δ(x_{s,n}) = x_{s,n+1} is the [free δ-ring](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.lift) on a set, and its Frobenius is [faithfully flat](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.faithfullyFlat_frobenius) (Lemma 2.11). No p-torsion-freeness is assumed.
- **Uniqueness of the δ-structure on Witt vectors**: for a perfect ring k of characteristic p, W(k) has [exactly one δ-structure](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittVector.html#TauCeti.instUniqueDeltaRingWittVector), and every ring map W(k) → W(k′) is a δ-map (Corollary 2.31).
- **Distinguished elements of W(k)**: x = Σ [a_i] p^i is [distinguished exactly when a_1 is a unit](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittVector.html#TauCeti.DeltaRing.isDistinguished_iff_isUnit_teichmullerCoeff_one) (Lemma 2.33). This is the criterion that perfect prisms rest on.
- **Rigidity of maps of prisms**: a map of prisms (A, I) → (B, J) [has IB = J](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.map_ideal_eq). Conversely, a complete δ-A-algebra with no I-torsion gives the [extended prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.baseChange) (B, IB) (Lemma 3.5).

### Notable definitions and infrastructure

- The [oriented prism of a distinguished nonzerodivisor](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Orientation.html#TauCeti.Prism.ofIsDistinguished) d of a derived (p, d)-complete δ-ring. [Every oriented prism has this form](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Orientation.html#TauCeti.Prism.Orientation.eq_ofIsDistinguished), so new examples reduce to checking that d is distinguished, regular and gives a complete ring.
- The two perfections of a δ-ring, the [direct perfection](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/ColimPerfection.html#TauCeti.DeltaRing.ColimPerfection.lift) colim_φ and the [inverse perfection](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Perfection.html#TauCeti.DeltaRing.limPerfection.lift) lim_φ. They are the left and right adjoints to the inclusion of perfect δ-rings, which is the categorical half of §0.65.
- The [δ-stabilization](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Quotient.html#TauCeti.DeltaRing.deltaStabilization) of an ideal, whose quotient is the [universal δ-ring](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Quotient.html#TauCeti.DeltaRing.deltaStabilizationLiftEquiv) in which the ideal vanishes. It is the tool for cutting envelopes out of free δ-algebras.

### Roadmap coverage

Layer 0 is partial.

Done or substantially done:
- the integral δ-algebra and its tests (§§0.1–0.15);
- Witt sections (§§0.16–0.21);
- localization (§§0.22–0.28);
- completion (§§0.29–0.39);
- δ-ideals and universal quotients (§§0.47–0.54);
- the free δ-ring (§0.55), together with products and tensor products of δ-rings;
- p-torsion in δ-rings (§0.64);
- perfect elements have rank one (§0.66);
- the first half of §0.67;
- maps of prisms (§0.73);
- rigidity.

The standard prisms are largely done. The crystalline prisms, Breuil–Kisin and q-de Rham are constructed and bounded, but the reductions O_K and ℤ_p[ζ_p] are not identified. Section 0.65 has the uniqueness of the δ-structure on W(k) and both perfection adjoints, but not the equivalence A ≅ W(A/p). Not established here:
- the radical-target statements (§§0.40–0.46);
- the cofree Witt δ-ring (§0.56);
- simplicial δ-rings (§0.60);
- generator changes (§§0.62–0.63);
- Lemma 2.34;
- PD envelopes (§§0.68–0.71);
- the universal oriented prism (§0.78), of which only the localization making d distinguished exists;
- torsion bounds (§§0.79–0.92);
- envelopes (§0.93).

Layers 1 and 2 are untouched.

## The frontier

- **Reductions of the standard prisms**: identify W(k)⟦u⟧/(E) with O_K via u ↦ π, and ℤ_p⟦q − 1⟧/([p]_q) with ℤ_p[ζ_p]. Also show that neither prism is perfect (§§0.76–0.77).
- **The cofree Witt δ-ring**: put the δ-structure on W(R) for every commutative ring R, with δ-maps into W(R) corresponding to ring maps into R (§0.56). Products and tensor products are now available, but only perfect k of characteristic p is covered.
- **Witt reconstruction of perfect δ-rings**: show that a perfect p-complete δ-ring A is W(A/p), giving the equivalence with perfect 𝔽_p-algebras (§0.65). Uniqueness on W(k) and both perfections are in place. The README routes this through the cofree statement.
- **The universal oriented prism**: complete the free δ-ring on d with δ(d) inverted at (p, d), prove its universal property among oriented prisms, and prove Frobenius flatness modulo (p, d) (§0.78).
- **Envelopes over orientable prisms**: prove existence of the universal prism under a δ-A-pair (B, J) (§0.93), using δ-stabilization and free δ-algebras. The relative prismatic site of Layer 1 waits on this.
