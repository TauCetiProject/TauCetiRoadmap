<!--tauceti-status:v1 {"roadmap":"RealSurfacePeriodIndex","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"real closures at an ordering, signatures at an ordering, inverse limits of Harrison spaces, Artin–Lang, Pfister's local–global principle, §§0.5 and 0.7–0.15","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"90d0482cea3e466951a1e7d337b01fe4c3fc46bb83a688acdb2a5a04d7dbd64e","roadmap":"RealSurfacePeriodIndex","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RealSurfacePeriodIndex

This file documents the status of the RealSurfacePeriodIndex roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 0 has landed. The space of orderings with its Harrison topology (§0.1) is essentially done, §0.2 has compactness but not inverse limits, and §0.6 has the zero-total-signature predicate and the Elman–Lam invariant with their basic API. Nothing from Layers 1–9 appears in the evidence for this first report, and none of the headline theorems (de Jong's theorem, period equals index on real surfaces, u = 4) has begun.

### Named results

- **The Artin–Schreier criterion** — a field has an ordering exactly when −1 is not a sum of squares, stated as [`TauCeti.OrderingSpace.nonempty_iff_isSemireal`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.nonempty_iff_isSemireal).
- **Compactness of the Harrison space** — the space of orderings of any field is compact, via an ultrafilter argument ([`TauCeti.OrderingSpace.instCompactSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.instCompactSpace)), and it is totally separated because the Harrison sets are clopen ([`TauCeti.OrderingSpace.instTotallySeparatedSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.instTotallySeparatedSpace)).
- **Uniqueness of the ordering of a real closed field** — a real closed field has exactly one ordering, whose cone is its squares ([`TauCeti.OrderingSpace.instUnique`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.instUnique)).
- **Isotropy above the Elman–Lam invariant** — every form of zero total signature whose dimension exceeds u(K) is isotropic ([`QuadraticForm.not_anisotropic_of_elmanLamInvariant_lt_finrank`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ZeroTotalSignature.html#QuadraticForm.not_anisotropic_of_elmanLamInvariant_lt_finrank)). This is the shape in which the roadmap's u ≤ 4 theorem (§7.8) will be used, but it is not that theorem.

### Notable definitions and infrastructure

- **The space of orderings** ([`TauCeti.OrderingSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace)) with the Harrison topology, restriction along field maps ([`TauCeti.OrderingSpace.comap`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.comap)) and the locally constant sign of an element. It also provides the cone order that turns an ordering into an ordered-field structure. This is what the real closures of §0.3, the signatures of §0.4 and the survival locus of §0.5 will be built on.
- **Zero total signature** ([`QuadraticForm.HasZeroTotalSignature`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ZeroTotalSignature.html#QuadraticForm.HasZeroTotalSignature)), the predicate used in the roadmap's Lean statements. Over every real closed field above K, the form must have a totally isotropic subspace of half its dimension. It holds for hyperbolic forms, is invariant under isometry, is closed under orthogonal sums and forces even dimension over a real field.
- **The Elman–Lam u-invariant** ([`TauCeti.elmanLamInvariant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ZeroTotalSignature.html#TauCeti.elmanLamInvariant)), valued in ℕ∞. It is bounded by the classical u-invariant, agrees with it over nonreal fields and vanishes for real closed fields.

### Roadmap coverage

Layer 0 is partial. §0.1 is done. §0.2 has compactness and total separation but not the identification of the space of orderings of a directed union with an inverse limit. §0.6 has its definitions and most of its listed API, but not the equivalence, for nondegenerate forms, between zero total signature and vanishing signature at every ordering, which needs §0.4. §§0.3–0.5, the Artin–Lang theorem (§0.5a), Pfister's local–global principle (§0.6a) and §§0.7–0.15 have not started. A second compactness instance for the Harrison space exists under a separate namespace ([`TauCeti.FieldTheory.OrderingSpace.instCompactSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Harrison.html#TauCeti.FieldTheory.OrderingSpace.instCompactSpace), TauCeti#53039). Layers 1–9 are untouched as far as this report can see.

## The frontier

- **Real closure at a specified ordering (§0.3).** Translate an ordering into Tau Ceti's real closures of ordered fields, using the cone order that has now landed. The vanishing-at-real-closures predicate on Brauer classes is defined here, and Layer 7 uses it.
- **Signature at an ordering (§0.4), and the rest of §0.6.** Define the signature of a form at a varying ordering, show that it is locally constant and compatible with real closures, and then prove that zero total signature means vanishing signature at every ordering. That last step needs Sylvester's law over real closed fields.
- **Inverse limits of Harrison spaces (§0.2).** The space of orderings of a directed union is the inverse limit of the spaces of its subfields, and an empty limit of closed subsets forces one subset to be empty. The proof of u ≤ 4 (§7.8) needs this.
- **The clopen survival locus of a Brauer class (§0.5) and the Artin–Lang theorem (§0.5a).** These need §0.3. Artin–Lang also needs quantifier elimination for real closed fields from K3BlochGroups.
- **Layers 1–2 (de Jong's theorem and the real norm bound).** Besides Layer 0, these need Brauer groups of schemes and the Kummer sequence from SchemeAndStackFoundations, and Hodge-theoretic inputs from other roadmaps.
