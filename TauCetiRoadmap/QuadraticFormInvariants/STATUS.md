<!--tauceti-status:v1 {"roadmap":"QuadraticFormInvariants","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"beyond the milestones: explicit Hilbert-symbol tables over finite extensions of Q2 other than Q2 itself","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","state":"done"}],"readme_sha":"8df338c03fa0f1214d64dac764f33315fdea8512201c968185653b74f7332e58","roadmap":"QuadraticFormInvariants","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: QuadraticFormInvariants

This file documents the status of the QuadraticFormInvariants roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone the README lists is now proved, Layers 0 to 9. The last one to land was the exact sequence of Witt rings for a quadratic extension. What remains lies beyond the milestones or is excluded by design.

### Named results

- **The four-fold splitting criterion** — for units `a, b` of a field with `2` invertible, `ℍ[K,a,b]` is a matrix algebra exactly when `b` is a norm from `K(√a)`, exactly when `⟨1, −a, −b⟩` is isotropic ([`TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/SplittingCriterion.html#TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae)).
- **The local classification with realization** (O'Meara 63:20 and 63:23) — over a nonarchimedean local field with `2 ≠ 0`, regular forms are classified by rank, discriminant and Hasse invariant, and every admissible triple occurs ([`TauCeti.RegularFormClass.localInvariantsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Invariants.html#TauCeti.RegularFormClass.localInvariantsEquiv)).
- **Hilbert's product formula** — for `a, b` in a number field, the local Hilbert symbols at all places multiply to `1` ([`TauCeti.hilbertSymbol_productFormula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.html#TauCeti.hilbertSymbol_productFormula)).
- **The relative Stiefel-Whitney formula in degree two** (Kahn, Théorème 2) — for a quadratic extension `L/K` and `a ∈ Lˣ`, `w₂(Tr_*⟨a⟩) = w₂(Tr_*⟨1⟩) + N^{Ev}((a)) + w₁(Tr_*⟨1⟩) ∪ cor(a)` ([`TauCeti.sw2Class_formClass_traceTransfer_smul_sq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/QuadraticForm/StiefelWhitney/QuadraticExtension.html#TauCeti.sw2Class_formClass_traceTransfer_smul_sq)). It rests on the value of the Evens norm on a Kummer class, which is proved by Serre's matrix argument.
- **The exact sequence of a quadratic extension** (Lam VII Theorem 3.5) — for `L = K(√a)`, the kernel of base change `W(K) → W(L)` is `⟨1, −a⟩·W(K)` ([`TauCeti.WittRing.ker_baseChange_quadraticExtension`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/QuadraticExtension.html#TauCeti.WittRing.ker_baseChange_quadraticExtension)). Scharlau transfer maps the cokernel of base change isomorphically onto the annihilator of `⟨1, −a⟩` ([`TauCeti.WittRing.quotBaseChangeEquivKerMulOneFoldPfisterClass`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Exact.html#TauCeti.WittRing.quotBaseChangeEquivKerMulOneFoldPfisterClass)). Exactness at `W(L)` holds for every nonzero functional that sends the unit class to zero, not only for those with `s(1) = 0`, and fails for the trace unless `−a` is a square.

### Notable definitions and infrastructure

- **The Brauer comparison** `Br(K) ≅ H²(G_K, (Kˢ)ˣ)` ([`TauCeti.brauerCohomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/CrossedProduct/Comparison.html#TauCeti.brauerCohomologyEquiv)) carries `[(a,b)]` to `(a) ∪ (b)`. Through it the Hasse and Clifford invariants become Stiefel-Whitney classes.
- **The Clifford homomorphism** `I²/I³ → Br(K)[2]` ([`TauCeti.cliffordHomI2Bar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Clifford.html#TauCeti.cliffordHomI2Bar)) sends `⟨⟨a,b⟩⟩` to `[(a,b)]` (EKM Theorem 14.3). Its injectivity is Merkurjev's theorem, which the README excludes.
- **The Scharlau transfer on Witt rings** ([`TauCeti.WittRing.scharlauTransfer`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.html#TauCeti.WittRing.scharlauTransfer)) is `W(K)`-linear, commutes with base change, and changes by the unit `⟨c⟩` when the functional is multiplied by `c`. Its kernel and image are now known for quadratic extensions.

### Roadmap coverage

**Done:** Layers 0 to 9, every milestone the README lists. This includes the six-step `I²` homomorphism of §5F and, in Layer 9, the transfer and change of functional (§9A), the Galois setup (§9B), the Evens norm on Kummer classes (§9C), Kahn's formula in degrees one and two (§9D), and the exact sequence (§9E). Work beyond the milestones includes the real-closed theory, `u = 4` over local fields, the full `ℚ₂` Hilbert-symbol table and Serre's connectivity theorem for orthogonal bases. None of it changes a layer's state.

## The frontier

- **Dyadic Hilbert-symbol tables beyond `ℚ₂`**: `ℚ₂(√5)` has explicit unit square classes and relative Stiefel-Whitney tables. A search of the tree found no Hilbert-symbol table over it or over any other proper finite extension of `ℚ₂`. This lies beyond the milestones.
- **Handing off to the global theory**: `GlobalQuadraticForms` will use the local invariants, `u = 4` and the product formula for Hasse–Minkowski.
- **Graded cohomology**: the total Stiefel-Whitney class, the Evens norm in every degree, and Kahn's Théorème 2 for an arbitrary finite separable extension are excluded by the README by design.
