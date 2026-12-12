<!--tauceti-status:v1 {"roadmap":"QuadraticFormInvariants","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"beyond the milestones: explicit dyadic Hilbert-symbol tables over finite extensions of Q2 other than the tabulated cases","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"c3318cad53cc8843bc0372a46798d5ed5d4e197cd2df98a89ed127eca9ef68f5","roadmap":"QuadraticFormInvariants","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: QuadraticFormInvariants

This file documents the status of the QuadraticFormInvariants roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All ten layers are proved, including the roadmap's three high points: the four-fold splitting criterion, the local classification, and Kahn's relative Stiefel-Whitney formula in degree two. The revised README still records every layer as implemented, and it now names the current declaration for each milestone. What remains is work beyond the stated milestones, mainly explicit dyadic symbol tables.

### Named results

- **The four-fold splitting criterion** — for units `a, b` of a field with `2` invertible, `ℍ[K,a,b]` is a matrix algebra exactly when `b` is a norm from `K(√a)`, exactly when `b = x² − a y²` is solvable, and exactly when `⟨1, −a, −b⟩` is isotropic ([`TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/SplittingCriterion.html#TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae)).
- **The local classification with realization** (O'Meara 63:20 and 63:23, Serre IV Thm 7 and Prop 6) — over a nonarchimedean local field with `2 ≠ 0`, the map sending a regular form to its rank, discriminant and Hasse invariant is a bijection onto the admissible triples ([`TauCeti.RegularFormClass.localInvariantsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Invariants.html#TauCeti.RegularFormClass.localInvariantsEquiv)).
- **Hilbert's product formula** — for `a, b` in a number field, the local Hilbert symbols at the finite and real places multiply to `1` ([`TauCeti.hilbertSymbol_productFormula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.html#TauCeti.hilbertSymbol_productFormula)).
- **The relative Stiefel-Whitney formula in degree two** (Kahn, Théorème 2) — for a quadratic extension `L/K` and `a ∈ Lˣ`, `w₂(Tr_*⟨a⟩) = w₂(Tr_*⟨1⟩) + N^{Ev}((a)) + w₁(Tr_*⟨1⟩) ∪ cor(a)` ([`TauCeti.sw2Class_formClass_traceTransfer_smul_sq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/QuadraticForm/StiefelWhitney/QuadraticExtension.html#TauCeti.sw2Class_formClass_traceTransfer_smul_sq)).
- **The Clifford invariant over a real closed field** — over an ordered real closed field, a regular form has Clifford invariant `[(−1, −1)]` exactly when its signature is 3, 4, 5 or 6 modulo 8, and trivial invariant otherwise ([`TauCeti.RegularFormClass.cliffordInvariant_eq_ite_signature`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/RealClosed.html#TauCeti.RegularFormClass.cliffordInvariant_eq_ite_signature)).

### Notable definitions and infrastructure

- **The Brauer comparison**. The isomorphism `Br(K) ≅ H²(G_K, (Kˢ)ˣ)` ([`TauCeti.brauerCohomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/CrossedProduct/Comparison.html#TauCeti.brauerCohomologyEquiv)) carries `[(a,b)]` to `(a) ∪ (b)`. It is natural in finite separable scalar extension and commutes with lifting `K` to a larger universe. Through it, the Hasse and Clifford invariants become Stiefel-Whitney classes.
- **The quadratic norm conductor**. For a nonsquare radicand `a` of defect exponent `d` with `K(√a)/K` ramified, the principal units of depth `n` are all norms exactly when `n > 2v_K(2) − (d − v_K(a))` ([`TauCeti.unitFiltration_le_quadraticNormSubgroup_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Norm/Conductor.html#TauCeti.unitFiltration_le_quadraticNormSubgroup_iff)). Explicit dyadic norm computations start here.
- **The `u`-invariant**. It is the supremum of the dimensions of anisotropic forms ([`TauCeti.uInvariant`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/UInvariant.html#TauCeti.uInvariant)). It equals 4 over a nonarchimedean local field ([`TauCeti.uInvariant_eq_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Isotropy.html#TauCeti.uInvariant_eq_four)), 2 over a finite field, and is infinite over an ordered field.

### Roadmap coverage

**Done:** Layers 0 to 9, every milestone the README lists. The earlier bookkeeping gap in Layer 5 is closed, because the README now cites the even-rank Clifford computation under its current name, [`cliffordInvariant_formClass_eq_mk`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/RegularFormClass/Clifford.html#TauCeti.RegularFormClass.cliffordInvariant_formClass_eq_mk). In Layer 6C, the reduction of the local symbol to a square-class basis now cites [`hilbertSymbol_self`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.html#TauCeti.hilbertSymbol_self). That result gives `(a, a)_K = (a, −1)_K` over any field. Work beyond the milestones, namely the real-closed theory in Layers 4 and 5 and `u = 4` with dyadic norm-class counts in Layer 6, changes no layer's state. Full dyadic acceptance tables exist only for `ℚ₂`, `ℚ₂(√5)/ℚ₂`, and the unramified quadratic extension of a finite extension of `ℚ₂`.

## The frontier

- **Explicit dyadic tables beyond `ℚ₂`**: over a general finite extension of `ℚ₂`, the Hilbert symbol is still pinned down only abstractly. Counts of unit norm square classes are known for the Eisenstein and uniformizer families and for radicands of odd defect, but explicit symbol tables have not been written. This goes beyond the stated milestones.
- **Handing off to the global theory**: `GlobalQuadraticForms` uses the local invariants, `u = 4` over local fields and the product formula for Hasse–Minkowski and the global classification. That work is outside this roadmap.
- **Graded cohomology**: the README excludes three items by design: the total Stiefel-Whitney class, the Evens norm in every degree, and Kahn's Théorème 2 for an arbitrary finite separable extension. They belong to a development of graded continuous cohomology.
