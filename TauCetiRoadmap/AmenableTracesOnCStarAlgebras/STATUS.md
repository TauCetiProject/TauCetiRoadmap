<!--tauceti-status:v1 {"roadmap":"AmenableTracesOnCStarAlgebras","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"uniqueness of the normal vector trace (1.4); rational trace-approximating embeddings and trace-preserving expectations (1.6)","state":"partial"},{"id":"Layer 2","remaining":"Ozawa's lemma (2.4), needing Powers–Størmer; normal extension to the bidual (2.5)","state":"partial"},{"id":"Layer 3","remaining":"finite-dimensional approximants in 3.2, which depend on the rational embeddings of 1.6","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"weak nuclearity and Lance's criterion (5.1); uniform amenable traces and injective GNS algebras (5.2); nuclear and exact algebras (5.3–5.4)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0eccaf7e6cdf0ff9791a9025e13636cd81999e86c1f29f1b03d11c540064fefd","roadmap":"AmenableTracesOnCStarAlgebras","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: AmenableTracesOnCStarAlgebras

This file documents the status of the AmenableTracesOnCStarAlgebras roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3, the theory of the three trace classes, is complete except for one reformulation: approximants into finite-dimensional algebras. Layers 1 and 2 are each missing a few named lemmas: the rational embeddings, Ozawa's lemma and the bidual extension. Layer 5 has only the definitions of nuclear maps and algebras. Hypertraces, Connes–Kirchberg, faces, the examples layer and the quasidiagonality results have not begun.

### Named results

- **Tensor products of amenable traces (Brown, Proposition 3.5.7)**: if `τ` and `γ` are amenable, so is `τ ⊗ γ` on `A ⊗min B`, and likewise for quasidiagonal and uniform amenable traces. For states of unital algebras the converse holds too. See [`IsAmenableTrace.productFunctional`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Tensor.html#PositiveContinuousLinearMap.IsAmenableTrace.productFunctional) and [`isAmenableTrace_productFunctional_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Tensor.html#PositiveContinuousLinearMap.isAmenableTrace_productFunctional_iff).
- **Amenable traces as limits of approximants (Brown, Theorem 3.1.6 (2))**: a trace is amenable exactly when it is recovered pointwise by a net of completely positive contractions into matrix algebras that is asymptotically multiplicative in 2-norm. On separable algebras a sequence suffices, and the other two classes have the same forms. See [`isAmenableTrace_iff_exists_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Net.html#PositiveContinuousLinearMap.isAmenableTrace_iff_exists_tendsto).
- **Convexity and closure of the trace classes (Brown, Proposition 3.5.1)**: all three classes are convex. Amenable and quasidiagonal traces are weak-* closed in `T(A)`, and uniform amenable traces are norm closed in the dual. See [`convex_amenableTraces`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Basic.html#TauCeti.convex_amenableTraces).
- **Unital approximants (Brown, Lemma 2.7)**: on a unital algebra, all three classes can be tested with unital completely positive maps. The proof goes through the Choi–Effros factorization and the 2-norm and norm unitalizations. See [`isAmenableTrace_iff_exists_unital`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Unital.html#PositiveContinuousLinearMap.isAmenableTrace_iff_exists_unital).
- **Brown's commutator identity (Brown, Lemma 2.1)**: for a finite-rank projection `P`, `‖PT − TP‖²_HS / dim K` is the sum of the 2-norm defects of the compression at `T` and `T*`. Consequently, compressions to a Følner-type net of projections are asymptotically multiplicative. See [`sq_hilbertSchmidtNorm_commutator_div_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Compression/Commutator.html#CompletelyPositiveMap.sq_hilbertSchmidtNorm_commutator_div_finrank).

### Notable definitions and infrastructure

- **The three approximation properties**: [`IsAmenableTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Basic.html#PositiveContinuousLinearMap.IsAmenableTrace), [`IsQuasidiagonalTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Basic.html#PositiveContinuousLinearMap.IsQuasidiagonalTrace) and [`IsUniformAmenableTrace`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/AmenableTrace/Basic.html#PositiveContinuousLinearMap.IsUniformAmenableTrace), in the finite-set form the README asks for. Every later layer is stated in their terms.
- **Product functionals on the minimal tensor product**: the [product functional](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/ProductState.html#TauCeti.MinTensorProduct.productFunctional) `τ ⊗ γ` has slice formulas and depends continuously on its factors. Together with [`M_m ⊗min M_n ≅ M_{m×n}`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/MinTensor/Matrix.html#TauCeti.MinTensorProduct.kroneckerEquiv), it lets approximants be tensored.
- **Rational density states**: every state of `B(H)` is a weak-* limit of [density states with rational eigenvalues](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/State/Density.html#TauCeti.closure_rationalDensityStates). Ozawa's lemma, and through it the hypertrace direction of Connes–Kirchberg, starts from these.

### Roadmap coverage

**Layer 3 is partial.** §3.1 and §3.3–§3.5 are done, and §3.2 is done except for its finite-dimensional approximants.

**Layer 1 is partial.** §1.1–§1.3, §1.5 and §1.7 are done; §1.7 now includes the density of finite-rank and rational density states. In §1.4, the vector trace on `M_τ` is now known to be faithful and [normal](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/GNS/Trace.html#PositiveLinearMap.isNormalFunctional_gnsVectorState), but its uniqueness among normal functionals extending `τ` is not in the index. In §1.6, Brown's Lemma 2.5 (rational trace-approximating embeddings) and the trace-preserving conditional expectations of Lemma 2.4 are missing.

**Layer 2 is partial.** §2.1–§2.3 are done. §2.4 (Ozawa's lemma) and §2.5 (normal extension to the bidual) are untouched.

**Layer 5 is partial.** Only §5.1's nuclear maps exist: [`CompletelyPositiveMap.IsNuclear`](https://taucetiproject.org/docs/TauCeti/Analysis/CStarAlgebra/CompletelyPositiveMap/Nuclear.html#CompletelyPositiveMap.IsNuclear), with its positive scaling, its composition API, and nuclear C*-algebras. Weak nuclearity, Lance's criterion and §5.2–§5.4 are missing.

**Layers 4, 6, 7 and 8 are untouched.** The index has no hypertraces, and no amenability results for commutative, AF or group algebras.

## The frontier

- **Finite-dimensional algebras (§1.6, §3.2)**: rational embeddings `B → M_n` that approximate a given trace through block multiplicities, and then approximants into finite-dimensional algebras with a tracial state. These embeddings also give §7.1's finite-dimensional case. The trace-preserving expectations need Tomiyama's theorem from VonNeumannAlgebras V13a.
- **Ozawa's lemma (§2.4)**: its inputs from §2.3 and §1.7 are now in place. What remains is the map `T ↦ P(T ⊗ 1)P` with exact trace `Tr(h ·)` and the defect bound on unitaries. The bound needs the Powers–Størmer inequality (VonNeumannAlgebras V13b), and the index contains no such inequality.
- **Hypertraces (§4.1–§4.2)**: the definition and its unitary-invariance form need nothing new. Representation independence needs Arveson's extension theorem, which the index does not contain. The step from a hypertrace to matrix approximations waits on §2.4.
- **Uniqueness of the vector trace (§1.4)**: show that a normal positive functional on `M_τ` agreeing with `τ` on `π_τ(A)` equals the vector trace, via ultraweak density of `π_τ(A)`.
- **Normal extension to the bidual (§2.5)**: this rests on CStarAlgebras C2.8, the bidual as a W*-algebra.
