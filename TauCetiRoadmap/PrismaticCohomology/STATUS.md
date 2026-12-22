<!--tauceti-status:v1 {"roadmap":"PrismaticCohomology","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"cofree Witt delta-ring W(R), Witt reconstruction of perfect delta-rings, universal oriented prism, PD and prismatic envelopes, torsion bounds","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"5a51580223f2feb2515d61a5ad20b7f78c8a33fcea898ead0d60b42c09630187","roadmap":"PrismaticCohomology","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: PrismaticCohomology

This file documents the status of the PrismaticCohomology roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well advanced. The integral δ-ring algebra, the free δ-ring in full, the standard examples of prisms and much of the theory of perfect δ-rings are in place. Still missing are the cofree Witt δ-ring, Witt reconstruction of perfect δ-rings, the universal oriented prism, envelopes and most torsion bounds. Layers 1 and 2, prismatic cohomology itself and its animated extension, have not begun.

### Named results

- **The free δ-ring, its flat Frobenius and its Frobenius coordinates** — the polynomial ring in the x_{s,n} with δ(x_{s,n}) = x_{s,n+1} is the [free δ-ring](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.lift) on a set, and its Frobenius is [faithfully flat](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.faithfullyFlat_frobenius). Once p is inverted, the φⁿ(x_{s,0}) become [polynomial generators](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/FrobeniusCoordinates.html#TauCeti.FreeDeltaRing.frobeniusCoordinates) and Frobenius acts by shifting n (Lemma 2.11 in full, with no p-torsion-freeness assumed).
- **The Breuil–Kisin and q-de Rham prisms** — (W(k)⟦u⟧, (E)) for an Eisenstein polynomial E over a perfect field k is a [bounded, orientable, transversal prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BreuilKisin/Prism.html#TauCeti.Prism.breuilKisin). So is [(ℤ_p⟦q − 1⟧, ([p]_q))](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/QDeRham.html#TauCeti.Prism.qDeRham), whose ideal is [not (q − 1)](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/QDeRham.html#TauCeti.Prism.ideal_ne_span_X_qDeRham).
- **Uniqueness of the δ-structure on Witt vectors** — for a perfect ring k of characteristic p, W(k) has [exactly one δ-structure](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittVector.html#TauCeti.instUniqueDeltaRingWittVector), and every ring map W(k) → W(k′) is a δ-map (Corollary 2.31).
- **Distinguished elements of W(k)** — x = Σ [a_i] p^i is [distinguished exactly when a_1 is a unit](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittVector.html#TauCeti.DeltaRing.isDistinguished_iff_isUnit_teichmullerCoeff_one) (Lemma 2.33). Perfect prisms rest on this criterion.
- **Rigidity of maps of prisms** — a map of prisms (A, I) → (B, J) [has IB = J](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.map_ideal_eq). Conversely, a complete δ-A-algebra with no I-torsion gives the [extended prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Rigidity.html#TauCeti.Prism.baseChange) (B, IB) (Lemma 3.5).

### Notable definitions and infrastructure

- The [oriented prism of a distinguished nonzerodivisor](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Orientation.html#TauCeti.Prism.ofIsDistinguished) d of a derived (p, d)-complete δ-ring. Since [every oriented prism has this form](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Orientation.html#TauCeti.Prism.Orientation.eq_ofIsDistinguished), building a new example comes down to checking that d is distinguished and regular and that the ring is complete.
- The two perfections of a δ-ring, the [direct perfection](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/ColimPerfection.html#TauCeti.DeltaRing.ColimPerfection.lift) colim_φ and the [inverse perfection](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Perfection.html#TauCeti.DeltaRing.limPerfection.lift) lim_φ. They are the left and right adjoints to the inclusion of perfect δ-rings, which is the categorical half of §0.65.
- The [δ-stabilization](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Quotient.html#TauCeti.DeltaRing.deltaStabilization) of an ideal, whose quotient is the universal δ-ring in which the ideal vanishes. This is the tool for cutting envelopes out of free δ-algebras.

### Roadmap coverage

Layer 0 is partial. The following are done:

- the integral δ-algebra, its tests, Witt sections, localization and completion (§§0.1–0.39);
- δ-ideals and universal quotients (§§0.47–0.54);
- the free δ-ring (§0.55);
- the factor lemmas for distinguished elements, with [distinguishedness detected by p ∈ (d, φ(d))](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Distinguished.html#TauCeti.DeltaRing.isDistinguished_iff_natCast_mem_span_frobenius) (§0.62 and §0.63(a));
- p-torsion (§0.64), rank one (§0.66) and the first half of §0.67;
- maps of prisms (§0.73) and rigidity.

The crystalline, Breuil–Kisin and q-de Rham prisms are constructed, but their reductions are not identified. §0.65 has uniqueness on W(k) and both perfection adjoints, but not A ≅ W(A/p).

Searching the tree index turned up nothing for:

- the radical-target statements (§§0.40–0.46);
- the cofree Witt δ-ring (§0.56) and the Joyal operations (§0.92);
- simplicial δ-rings (§0.60);
- Lemma 3.1 (§0.63(b)) and Lemma 2.34;
- PD envelopes (§§0.68–0.71);
- the universal oriented prism (§0.78), beyond the localization that makes d distinguished;
- most torsion bounds (§§0.80–0.92);
- envelopes (§0.93).

Layers 1 and 2 are untouched.

## The frontier

- **Reductions of the standard prisms**: identify W(k)⟦u⟧/(E) with O_K via u ↦ π, and ℤ_p⟦q − 1⟧/([p]_q) with ℤ_p[ζ_p], and show that neither prism is perfect (§§0.76–0.77).
- **The cofree Witt δ-ring**: put a δ-structure on W(R) for every commutative ring R, with δ-maps into W(R) matching ring maps into R (§0.56). With the free side now complete, this is the missing adjoint. So far only perfect k of characteristic p is covered.
- **Witt reconstruction of perfect δ-rings**: show that a perfect p-complete δ-ring A is W(A/p) (§0.65). Uniqueness on W(k) and both perfections are in place. The README routes this through the cofree statement.
- **The universal oriented prism**: complete the free δ-ring on d with δ(d) inverted at (p, d), then prove its universal property among oriented prisms and Frobenius flatness modulo (p, d) (§0.78).
- **Envelopes over orientable prisms**: construct the universal prism under a δ-A-pair (B, J) (§0.93) from δ-stabilization and free δ-algebras. The relative prismatic site of Layer 1 waits on this.
