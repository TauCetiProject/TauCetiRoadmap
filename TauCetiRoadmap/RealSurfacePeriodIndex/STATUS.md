<!--tauceti-status:v1 {"roadmap":"RealSurfacePeriodIndex","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"inverse limits (§0.2), signatures (§0.4), clopen survival locus (§0.5), Artin–Lang, Pfister, per | ind (§0.12), §§0.7–0.9, 0.11, 0.13–0.15","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"0b3e2cad5abc5c8f1249f4155eb9f2febc954d97cb71914c34c4acc0919d0f97","roadmap":"RealSurfacePeriodIndex","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: RealSurfacePeriodIndex

This file documents the status of the RealSurfacePeriodIndex roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial, though it has grown. The space of orderings (§0.1) and real closures at an ordering (§0.3) are essentially done. Springer's theorem (§0.10) is proved in its isotropy form, and the Elman–Lam invariant (§0.6) and the index of a Brauer class (§0.12) are defined with basic API. Signatures at an ordering, the clopen survival locus, Artin–Lang, Pfister's local–global principle and the remaining classical inputs have not begun. Layers 1–9 are untouched, so none of the headline theorems (de Jong's theorem, period equals index on real surfaces, u = 4) has started.

### Named results

- **Springer's theorem** — over the fraction field of a Henselian valuation ring in which 2 is a unit, a diagonal form ⟨u₁, …, u_r⟩ ⊥ π⟨v₁, …, v_s⟩ with unit coefficients is anisotropic exactly when both residue forms are ([`TauCeti.anisotropic_weightedSumSquares_sumElim_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Diagonal/ValuationRing.html#TauCeti.anisotropic_weightedSumSquares_sumElim_iff)).
- **Existence of real closures at an ordering** — every ordering of a field has a real closure, built in the field's own universe ([`TauCeti.OrderingSpace.exists_isRealClosure`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/RealClosure.html#TauCeti.OrderingSpace.exists_isRealClosure)).
- **Vanishing at all real closures** — a Brauer class vanishes at every ordering exactly when it becomes trivial over every real closed field above K. This is the birational form of the hypothesis of the roadmap's Theorem 0.4 ([`BrauerGroup.forall_vanishesAt_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/BrauerGroup/Ordering.html#BrauerGroup.forall_vanishesAt_iff)).
- **The Artin–Schreier criterion** — a field has an ordering exactly when −1 is not a sum of squares ([`TauCeti.OrderingSpace.nonempty_iff_isSemireal`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.nonempty_iff_isSemireal)).
- **Compactness of the Harrison space** — the space of orderings of any field is compact ([`TauCeti.OrderingSpace.instCompactSpace`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/Space.html#TauCeti.OrderingSpace.instCompactSpace)), and the clopen Harrison sets separate its points.

### Notable definitions and infrastructure

- **Real closure at an ordering** ([`TauCeti.OrderingSpace.IsRealClosure`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/RealClosure.html#TauCeti.OrderingSpace.IsRealClosure)) is a real closed field, algebraic over F, in which the cone of P becomes squares. It is compatible with restriction along algebraic extensions, and the algebraic part of any real closed field over F is one. This is what signatures at an ordering (§0.4), the survival locus (§0.5) and Artin–Lang (§0.5a) are meant to be built on.
- **The Elman–Lam invariant** ([`TauCeti.elmanLamInvariant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ZeroTotalSignature.html#TauCeti.elmanLamInvariant)) is built on the zero-total-signature predicate of the roadmap's Lean statements. Every form of zero total signature above it in dimension is isotropic, which is the shape in which u ≤ 4 (§7.8) will be used.
- **The index of a Brauer class** ([`BrauerGroup.index`](https://taucetiproject.org/docs/TauCeti/Algebra/BrauerGroup/Index.html#BrauerGroup.index)) is the index of its central division representative and agrees with that of every central simple algebra in the class. Every period–index statement of the roadmap is phrased in terms of it.

### Roadmap coverage

Layer 0 is partial, section by section:

- §0.1 is done.
- §0.2 has compactness but not inverse limits over directed unions.
- §0.3 is done except the identification of Br(R) with ℤ/2 for an arbitrary real closed R; the tree index has it only for ℝ, as [`TauCeti.Quaternion.brauerGroupMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/BrauerGroup/Real.html#TauCeti.Quaternion.brauerGroupMulEquiv).
- §0.4 is not begun.
- §0.5 has only the pointwise vanishing predicate, not the clopen locus.
- §0.6 has its definitions but not the equivalence with vanishing signatures.
- §0.10 has both directions of the isotropy statement, but not the Witt-ring splitting or the ℂ((y₁))((y₂)) example.
- §0.12 has the index with basic API, but not the divisibility of the index by the period, the splitting-field characterisation or the behaviour under extension.
- §§0.5a, 0.6a, 0.8, 0.9, 0.11 and 0.13–0.15 have nothing in the tree index. For §0.7, only the notion of a C_i field exists; the Tsen–Lang theorem itself is to come from QuadraticFormInvariantsPartII.

Layers 1–9 are untouched.

## The frontier

- **Signature at an ordering (§0.4), and the rest of §0.6.** With real closures now available, define sign_P(q), show that it is computed in any real closure, compatible with restriction and locally constant. Then identify zero total signature with vanishing signature at every ordering.
- **The clopen survival locus (§0.5).** Upgrade the pointwise vanishing predicate to the clopen set Z(β) through the signature of the reduced trace form. This needs §0.4, and the identification of Br(R) with ℤ/2 over a general real closed field.
- **Period and index (§0.12).** Prove that the period divides the index and that both have the same prime divisors, and give the index's behaviour under field extension. Divisibility goes through corestriction, from HeightsRationalPointsAndObstructions §2.19a.
- **Inverse limits of Harrison spaces (§0.2).** The space of orderings of a directed union is the limit of those of its subfields. The proof of u ≤ 4 (§7.8) needs this.
- **The Artin–Lang theorem (§0.5a).** Its real-closure input is now in place. It still needs quantifier elimination for real closed fields from K3BlochGroups §5.8.
