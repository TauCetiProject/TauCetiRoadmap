<!--tauceti-status:v1 {"roadmap":"QuadraticFormInvariants","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"beyond the milestones: explicit Hilbert-symbol tables over finite extensions of Q2 other than Q2 itself","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","remaining":"exactness of W(K) -\u003e W(K) -\u003e W(L) -\u003e W(K) -\u003e W(K) for L = K(sqrt a) (Lam VII Thm 3.5): ker of base change, ker and image of transfer","state":"partial"}],"readme_sha":"8df338c03fa0f1214d64dac764f33315fdea8512201c968185653b74f7332e58","roadmap":"QuadraticFormInvariants","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: QuadraticFormInvariants

This file documents the status of the QuadraticFormInvariants roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 8 are proved, from the four-fold splitting criterion through the local classification to the Brauer comparison and Stiefel-Whitney classes. Layer 9 is done apart from one milestone, the exact sequence of Witt rings for a quadratic extension (Lam VII Theorem 3.5), for which a search of the tree found no declaration.

### Named results

- **The four-fold splitting criterion** — for units `a, b` of a field with `2` invertible, `ℍ[K,a,b]` is a matrix algebra exactly when `b` is a norm from `K(√a)`, exactly when `⟨1, −a, −b⟩` is isotropic ([`TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/SplittingCriterion.html#TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae)).
- **The local classification with realization** (O'Meara 63:20 and 63:23) — over a nonarchimedean local field with `2 ≠ 0`, regular forms are classified by rank, discriminant and Hasse invariant, and every admissible triple occurs ([`TauCeti.RegularFormClass.localInvariantsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Invariants.html#TauCeti.RegularFormClass.localInvariantsEquiv)).
- **Hilbert's product formula** — for `a, b` in a number field, the local Hilbert symbols at all places multiply to `1` ([`TauCeti.hilbertSymbol_productFormula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.html#TauCeti.hilbertSymbol_productFormula)).
- **The value of the Evens norm on a Kummer class** (Kahn, Lemme II.2.1; Serre, Théorème 1′) — for `L = K(√d)` and `a ∈ Lˣ` with `Tr a ≠ 0`, `N^{Ev}((a)) = (Tr a) ∪ (−d·N a) + (2) ∪ (d)`, and `(2) ∪ (d)` at trace zero ([`TauCeti.galoisEvens2_kummerClass`](https://taucetiproject.org/docs/TauCeti/FieldTheory/QuadraticForm/StiefelWhitney/Evens/Kummer/Value.html#TauCeti.galoisEvens2_kummerClass)). It is proved by Serre's explicit `2 × 2` matrix argument in the `Pin⁺` model.
- **The relative Stiefel-Whitney formula in degree two** (Kahn, Théorème 2) — for a quadratic extension `L/K` and `a ∈ Lˣ`, `w₂(Tr_*⟨a⟩) = w₂(Tr_*⟨1⟩) + N^{Ev}((a)) + w₁(Tr_*⟨1⟩) ∪ cor(a)` ([`TauCeti.sw2Class_formClass_traceTransfer_smul_sq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/QuadraticForm/StiefelWhitney/QuadraticExtension.html#TauCeti.sw2Class_formClass_traceTransfer_smul_sq)). For a quadratic extension the cross term vanishes, so the Evens norm is exactly the change of `w₂` under twisting. The README's dyadic acceptance example `ℚ₂(√5)/ℚ₂` is computed in full.

### Notable definitions and infrastructure

- **The Brauer comparison** `Br(K) ≅ H²(G_K, (Kˢ)ˣ)` ([`TauCeti.brauerCohomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/CrossedProduct/Comparison.html#TauCeti.brauerCohomologyEquiv)) carries `[(a,b)]` to `(a) ∪ (b)`. Through it the Hasse and Clifford invariants become Stiefel-Whitney classes: on forms of rank `2m` with trivial signed discriminant, `ι(c(q)) = w₂(q) + C(m,2)·((−1) ∪ (−1))`.
- **The Clifford homomorphism** `I²/I³ → Br(K)[2]` ([`TauCeti.cliffordHomI2Bar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Clifford.html#TauCeti.cliffordHomI2Bar)) sends `⟨⟨a,b⟩⟩` to `[(a,b)]` (EKM Theorem 14.3). Its injectivity is Merkurjev's theorem, which the README excludes.
- **The Scharlau transfer on Witt rings** ([`TauCeti.WittRing.scharlauTransfer`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.html#TauCeti.WittRing.scharlauTransfer)) is `W(K)`-linear and commutes with base change. The open milestone describes its kernel and image.

### Roadmap coverage

**Done:** Layers 0 to 8, every milestone the README lists, including the six-step `I²` homomorphism of §5F. Work beyond the milestones includes the real-closed theory, `u = 4` over local fields, the full `ℚ₂` Hilbert-symbol table and Serre's connectivity theorem for orthogonal bases. It changes no layer's state.

**Partial:** Layer 9. §9A (the transfer and change of functional), §9B (the Galois setup and the kernel of restriction), §9C (the value of the Evens norm on every Kummer class) and §9D (Kahn's formula in degrees one and two, with its dyadic example) are proved. §9E, the exact sequence, is not.

## The frontier

- **The exact sequence of a quadratic extension**: for `L = K(√a)` and a functional `s` with `s(1) = 0`, the cycle `W(K) → W(K) → W(L) → W(K) → W(K)`, built from multiplication by `⟨1, −a⟩`, base change and transfer, must be shown exact at its three middle terms. That means `ker r = ⟨1, −a⟩·W(K)`, `ker s_* = r(W(K))` and `im s_* = ann⟨1, −a⟩`. The ingredients are in the tree: [`TauCeti.WittRing.baseChange`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/BaseChange.html#TauCeti.WittRing.baseChange), the transfer, [`TauCeti.oneFoldPfisterClass`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/FundamentalIdeal.html#TauCeti.oneFoldPfisterClass), Witt cancellation and the hyperbolic-pair lemmas for isotropic forms.
- **Dyadic Hilbert-symbol tables beyond `ℚ₂`**: `ℚ₂(√5)` has explicit unit square classes and relative Stiefel-Whitney tables, but no Hilbert-symbol table over it or any other proper finite extension of `ℚ₂` was found in the tree. This lies beyond the milestones.
- **Handing off to the global theory**: `GlobalQuadraticForms` will consume the local invariants, `u = 4` and the product formula for Hasse–Minkowski.
- **Graded cohomology**: the total Stiefel-Whitney class, the Evens norm in every degree, and Kahn's Théorème 2 for an arbitrary finite separable extension are excluded by the README by design.
