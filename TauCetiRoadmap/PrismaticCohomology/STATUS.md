<!--tauceti-status:v1 {"roadmap":"PrismaticCohomology","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reductions of the standard prisms, Lemma 3.1 and rest of Lemma 3.7, PD envelopes, simplicial δ-rings, Joyal operations, §§0.87–0.89, 0.91, radical targets","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"5a51580223f2feb2515d61a5ad20b7f78c8a33fcea898ead0d60b42c09630187","roadmap":"PrismaticCohomology","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: PrismaticCohomology

This file documents the status of the PrismaticCohomology roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 now contains all four headline statements of the README. These are the free and cofree δ-rings, Witt reconstruction of perfect p-complete δ-rings and general envelopes over orientable prisms, and the universal oriented prism and the main torsion bounds are also in. Still missing from Layer 0 are the reductions of the standard prisms, Lemma 3.1, most of Lemma 3.7, PD envelopes and a few smaller items. Layers 1 and 2, prismatic cohomology itself and its animated extension, have not begun.

### Named results

- **The two adjoints of the forgetful functor**: the polynomial ring in the x_{s,n} is the [free δ-ring](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.lift), with [faithfully flat Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Free.html#TauCeti.FreeDeltaRing.faithfullyFlat_frobenius). On the other side, [Witt vectors are the cofree δ-rings](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittVector.html#TauCeti.WittVector.deltaLift): for every commutative ring R, p-torsion allowed, δ-maps into W(R) correspond to ring maps into R (BS22 Lemma 2.11, Remark 2.7).
- **Witt reconstruction of perfect δ-rings**: a perfect p-adically complete δ-ring A [is W(A/p)](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/PerfectComplete.html#TauCeti.DeltaRing.IsPerfect.exists_ringEquiv_wittVector), compatibly with reduction and Frobenius. Together with the [equivalence of strict p-rings and perfect 𝔽ₚ-algebras](https://taucetiproject.org/docs/TauCeti/Algebra/Category/Ring/StrictPRing.html#CommRingCat.strictPRingEquivalence), this gives the classification in Corollary 2.31.
- **The universal oriented prism**: the (p, d)-completion of the universal δ-ring with a distinguished element is a transversal prism with a [unique map to every oriented prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Universal.html#TauCeti.Prism.existsUnique_universalOriented_hom) sending d to the given generator. Its Frobenius induces a [faithfully flat map A/(p, d) → A/(p, dᵖ)](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Universal.html#TauCeti.Prism.faithfullyFlat_quotientMap_frobenius_universalOriented) (Example 3.4).
- **General envelopes over orientable prisms**: let (A, I) be an orientable prism, B a δ-A-algebra and J ⊇ IB an ideal of B. Then the pair has a [universal prism under it](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Envelope/Basic.html#TauCeti.Prism.IsOrientable.exists_isEnvelope), with no completeness, flatness or finiteness required of the input (§0.93).
- **The sharp torsion bound for perfect prisms**: a perfect prism is bounded and orientable, and [(A/I)[p^∞] = (A/I)[p]](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Perfect.html#TauCeti.Prism.torsion'_powers_eq_torsionBy_of_isPerfect) (Lemma 3.8). This rests on Lemma 2.34, that [distinguished elements are nonzerodivisors](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/Distinguished/Quotient.html#TauCeti.DeltaRing.IsDistinguished.mem_nonZeroDivisors) when A/p is reduced.

### Notable definitions and infrastructure

- The [oriented prism (Â, (d))](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Universal.html#TauCeti.Prism.orientedCompletion) on the (p, d)-completion of a δ-ring in which d is distinguished and (p, d) is weakly regular. It comes with its own universal property, and the universal oriented prism is the special case of the universal distinguished ring.
- The [complete envelope](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/CompleteEnvelope.html#TauCeti.CompleteEnvelope): the universal derived-complete δ-algebra without d-torsion in which d divides a given ideal. General envelopes are built from it, and the prismatic site of Layer 1 will use it.
- The bundled category of δ-rings, in which perfect δ-rings form a [reflective](https://taucetiproject.org/docs/TauCeti/Algebra/Category/DeltaRingCat/Perfection.html#TauCeti.DeltaRingCat.instReflectiveIsPerfectι) and coreflective subcategory, via colim_φ and lim_φ (Remark 2.27).

### Roadmap coverage

Layer 0 is partial. Done:

- the integral δ-algebra, its tests, Witt sections, localization and completion (§§0.1–0.39);
- δ-ideals and universal quotients (§§0.47–0.54);
- free and cofree δ-rings (§§0.55–0.56);
- distinguished elements and their factor lemmas (§§0.61–0.62, §0.63(a));
- p-torsion, perfect δ-rings, rank one and Lemmas 2.33–2.34 (§§0.64–0.67);
- maps of prisms and the crystalline, Breuil–Kisin, q-de Rham and universal oriented prisms (§§0.73–0.78), except the reductions;
- rigidity and Lemma 3.6 (§§0.79–0.80);
- Lemma 3.8 (§0.82);
- fpqc-local surjectivity of Frobenius (§0.90);
- general envelopes (§0.93).

Partial:

- the radical-target statements (§§0.40–0.46): the Frobenius unit test in a target with p in the Jacobson radical and the δ-structure on ℤ_(p) are in, but packaged statements were not found;
- Lemma 3.7 (§0.81): only classical completeness and bounded torsion modulo Jⁿ for M = B.

The tree index has nothing for:

- the reductions W(k)⟦u⟧/(E) ≅ O_K and ℤ_p⟦q − 1⟧/([p]_q) ≅ ℤ_p[ζ_p];
- simplicial δ-rings (§0.60);
- Lemma 3.1 (§0.63(b));
- PD envelopes (§§0.68–0.71);
- §§0.87–0.89 and §0.91;
- the Joyal operations δ_n (§0.92).

Layers 1 and 2 are untouched.

## The frontier

- **Reductions of the standard prisms**: identify W(k)⟦u⟧/(E) with O_K via u ↦ π, and ℤ_p⟦q − 1⟧/([p]_q) with ℤ_p[ζ_p], and show that neither prism is perfect (§§0.76–0.77).
- **Local orientation and the rest of Lemma 3.7**: Lemma 3.1 (§0.63(b)) is needed first, an ind-Zariski faithfully flat δ-extension that makes a locally principal prism ideal principal. Then come the flat-complex, flat-algebra and local-orientation parts of §0.81.
- **Joyal operations**: define δ_n as the Witt coordinates of the cofree unit [w_A](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/WittVector.html#TauCeti.DeltaRing.toWittVector), prove φⁿ(x) = Σ pⁱ δ_i(x)^{p^{n−i}}, and show the δ_n(x) freely generate the free δ-ring (§0.92).
- **PD envelopes as δ-envelopes**: §§0.68–0.71 feed the crystalline comparison of Layer 1.
- **The relative prismatic site (§§1.1–1.2)**: bounded prisms, rigidity and envelopes are in place, but local orientation of bounded prisms (above) is still missing.
