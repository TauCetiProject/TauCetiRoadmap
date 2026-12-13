<!--tauceti-status:v1 {"roadmap":"QuadraticFormInvariants","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288","ts":"2026-12-12T15:57:41Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"beyond the milestones: explicit dyadic Hilbert-symbol tables over finite extensions of Q2 other than Q2 itself","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","remaining":"exactness of W(K) -\u003e W(K) -\u003e W(L) -\u003e W(K) -\u003e W(K) for L = K(sqrt a) (Lam VII Thm 3.5): ker of base change, ker and image of transfer","state":"partial"}],"readme_sha":"b57fb7f11d8f3eab5f432a320b930ab653ba745c9b80aafa797d9e09bb4ec12a","roadmap":"QuadraticFormInvariants","to_sha":"1bfa714619a14c26388c4b015dc9b5aa33a54288"}-->
# Status: QuadraticFormInvariants

This file documents the status of the QuadraticFormInvariants roadmap up until `1bfa714` (2026-12-12T15:57:41Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 8 are proved, including the four-fold splitting criterion, the local classification, and Kahn's relative Stiefel-Whitney formula in degree two. Layer 9 is no longer complete. The revised README adds a milestone, the exact sequence of Witt rings for a quadratic extension, and states that Tau Ceti does not prove it. Searching the tree turned up no declaration that does.

### Named results

- **The four-fold splitting criterion** — for units `a, b` of a field with `2` invertible, `ℍ[K,a,b]` is a matrix algebra exactly when `b` is a norm from `K(√a)`. Equivalently, `b = x² − a y²` is solvable, or `⟨1, −a, −b⟩` is isotropic ([`TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/SplittingCriterion.html#TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae)).
- **The local classification with realization** (O'Meara 63:20 and 63:23, Serre IV Thm 7 and Prop 6) — take a nonarchimedean local field with `2 ≠ 0`. Sending a regular form to its rank, discriminant and Hasse invariant is a bijection onto the admissible triples ([`TauCeti.RegularFormClass.localInvariantsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Invariants.html#TauCeti.RegularFormClass.localInvariantsEquiv)).
- **Hilbert's product formula** — for `a, b` in a number field, the local Hilbert symbols at the finite and real places multiply to `1` ([`TauCeti.hilbertSymbol_productFormula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.html#TauCeti.hilbertSymbol_productFormula)).
- **The relative Stiefel-Whitney formula in degree two** (Kahn, Théorème 2) — for a quadratic extension `L/K` and `a ∈ Lˣ`, `w₂(Tr_*⟨a⟩) = w₂(Tr_*⟨1⟩) + N^{Ev}((a)) + w₁(Tr_*⟨1⟩) ∪ cor(a)` ([`TauCeti.sw2Class_formClass_traceTransfer_smul_sq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/QuadraticForm/StiefelWhitney/QuadraticExtension.html#TauCeti.sw2Class_formClass_traceTransfer_smul_sq)).
- **Serre's connectivity theorem for orthogonal bases** — in a regular quadratic space of dimension at least three, any two orthogonal bases are joined by a chain of orthogonal bases in which each step shares a vector ([`Module.Basis.reflTransGen_isOrtho_isContiguous`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Diagonal/Contiguous/Connected.html#Module.Basis.reflTransGen_isOrtho_isContiguous)). This is the comparison that Layer 0 makes with Witt's chain theorem.

### Notable definitions and infrastructure

- **The Brauer comparison**. The isomorphism `Br(K) ≅ H²(G_K, (Kˢ)ˣ)` ([`TauCeti.brauerCohomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/CrossedProduct/Comparison.html#TauCeti.brauerCohomologyEquiv)) carries `[(a,b)]` to `(a) ∪ (b)`. Through it, the Hasse and Clifford invariants become Stiefel-Whitney classes.
- **The quadratic norm conductor**. For a ramified `K(√a)/K`, it determines the exact depth from which all principal units are norms ([`TauCeti.unitFiltration_le_quadraticNormSubgroup_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Norm/Conductor.html#TauCeti.unitFiltration_le_quadraticNormSubgroup_iff)). Explicit dyadic norm computations start here.
- **The Scharlau transfer on Witt rings** ([`TauCeti.WittRing.scharlauTransfer`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.html#TauCeti.WittRing.scharlauTransfer)). It is `W(K)`-linear and compatible with base change. It is the map whose kernel and image the open exact-sequence milestone describes.

### Roadmap coverage

**Done:** Layers 0 to 8, every milestone the README lists. This includes the newer citations: contiguous orthogonal bases in Layer 0, and Witt decomposition of a degenerate form in Layer 1 ([`QuadraticForm.exists_equivalent_zero_radical_wittDecomposition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Degenerate.html#QuadraticForm.exists_equivalent_zero_radical_wittDecomposition)). Work beyond the milestones changes no layer's state. That work includes the real-closed theory in Layers 4 and 5, `u = 4` over local fields in Layer 6, and the explicit `ℚ₂` square-class basis and Hilbert-symbol table. **Partial:** Layer 9. The Scharlau transfer, its descent to Witt rings, the trace forms and Kahn's formula in degrees one and two are all proved. The exact sequence of a quadratic extension (Lam VII Theorem 3.5) is not.

## The frontier

- **The exact sequence of a quadratic extension**: for `L = K(√a)` and a functional `s` with `s(1) = 0`, the sequence `W(K) → W(K) → W(L) → W(K) → W(K)` must be shown exact at its three middle terms. The maps are multiplication by `⟨1, −a⟩`, base change, transfer, and multiplication by `⟨1, −a⟩` again. The three composites vanish by milestones already proved. What remains is exactness itself: `ker r = ⟨1, −a⟩·W(K)`, `ker s_* = r(W(K))`, and `im s_* = ann⟨1, −a⟩`. The ingredients are all in place: [`TauCeti.WittRing.baseChange`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/BaseChange.html#TauCeti.WittRing.baseChange), the transfer, [`TauCeti.oneFoldPfisterClass`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/FundamentalIdeal.html#TauCeti.oneFoldPfisterClass), and Witt cancellation.
- **Explicit dyadic tables beyond `ℚ₂`**: `ℚ₂` now has its full table, but over a general finite extension of `ℚ₂` the Hilbert symbol is still pinned down only abstractly. This goes beyond the stated milestones.
- **Handing off to the global theory**: `GlobalQuadraticForms` will use the local invariants, `u = 4` and the product formula for Hasse–Minkowski. That work is outside this roadmap.
- **Graded cohomology**: the README excludes three items by design. They are the total Stiefel-Whitney class, the Evens norm in every degree, and Kahn's Théorème 2 for an arbitrary finite separable extension.
