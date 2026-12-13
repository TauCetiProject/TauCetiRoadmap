<!--tauceti-status:v1 {"roadmap":"QuadraticFormInvariants","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"beyond the milestones: explicit Hilbert-symbol tables over finite extensions of Q2 other than Q2 itself","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"},{"id":"Layer 9","remaining":"exactness of W(K) -\u003e W(K) -\u003e W(L) -\u003e W(K) -\u003e W(K) for L = K(sqrt a) (Lam VII Thm 3.5): ker of base change, ker and image of transfer","state":"partial"}],"readme_sha":"8df338c03fa0f1214d64dac764f33315fdea8512201c968185653b74f7332e58","roadmap":"QuadraticFormInvariants","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: QuadraticFormInvariants

This file documents the status of the QuadraticFormInvariants roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 8 are proved. They include the four-fold splitting criterion, the local classification and the cup-norm theorem. Layer 9 is done apart from one milestone, the exact sequence of Witt rings for a quadratic extension (Lam VII Theorem 3.5). The README says Tau Ceti does not prove it, and a search of the tree found no declaration that does.

### Named results

- **The four-fold splitting criterion** — for units `a, b` of a field with `2` invertible, `ℍ[K,a,b]` is a matrix algebra exactly when `b` is a norm from `K(√a)`. Equivalent forms of the condition are that `b = x² − a y²` is solvable and that `⟨1, −a, −b⟩` is isotropic ([`TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae`](https://taucetiproject.org/docs/TauCeti/Algebra/Quaternion/SplittingCriterion.html#TauCeti.QuaternionAlgebra.nonempty_algEquiv_matrix_tfae)). As a consequence, Hamilton's quaternions over `ℚ_p` split exactly when `p ≠ 2` ([`Padic.nonempty_algEquiv_matrix_neg_one_neg_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Quaternion/Examples.html#Padic.nonempty_algEquiv_matrix_neg_one_neg_one_iff)).
- **The local classification with realization** (O'Meara 63:20 and 63:23, Serre IV Thm 7 and Prop 6) — over a nonarchimedean local field with `2 ≠ 0`, a regular form is determined by its rank, discriminant and Hasse invariant. Every admissible triple of these is realized ([`TauCeti.RegularFormClass.localInvariantsEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/QuadraticForm/Invariants.html#TauCeti.RegularFormClass.localInvariantsEquiv)).
- **Hilbert's product formula** — for `a, b` in a number field, the local Hilbert symbols at the finite and real places multiply to `1` ([`TauCeti.hilbertSymbol_productFormula`](https://taucetiproject.org/docs/TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.html#TauCeti.hilbertSymbol_productFormula)).
- **The relative Stiefel-Whitney formula in degree two** (Kahn, Théorème 2) — for a quadratic extension `L/K` and `a ∈ Lˣ`, `w₂(Tr_*⟨a⟩) = w₂(Tr_*⟨1⟩) + N^{Ev}((a)) + w₁(Tr_*⟨1⟩) ∪ cor(a)` ([`TauCeti.sw2Class_formClass_traceTransfer_smul_sq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/QuadraticForm/StiefelWhitney/QuadraticExtension.html#TauCeti.sw2Class_formClass_traceTransfer_smul_sq)). The README's acceptance example, `ℚ₂(√5)/ℚ₂`, is computed in full: both sides of the formula are worked out for every unit class and for the uniformizer coset ([`TauCeti.DyadicSqrtFive.existsUnique_relative_traceTransfer_values_of_even`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/WorkedExamples/DyadicSqrt/Five/Relative.html#TauCeti.DyadicSqrtFive.existsUnique_relative_traceTransfer_values_of_even)).
- **Serre's connectivity theorem for orthogonal bases** — in a regular quadratic space of dimension at least three, any two orthogonal bases are joined by a chain of orthogonal bases. Each consecutive pair in the chain shares a vector ([`Module.Basis.reflTransGen_isOrtho_isContiguous`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Diagonal/Contiguous/Connected.html#Module.Basis.reflTransGen_isOrtho_isContiguous)).

### Notable definitions and infrastructure

- **The Brauer comparison** `Br(K) ≅ H²(G_K, (Kˢ)ˣ)` ([`TauCeti.brauerCohomologyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/CrossedProduct/Comparison.html#TauCeti.brauerCohomologyEquiv)) carries `[(a,b)]` to `(a) ∪ (b)`. Through it, the Hasse and Clifford invariants become Stiefel-Whitney classes.
- **The kernel of restriction to `K(√d)`** — a class in `H²(G_K, 𝔽₂)` restricts to zero over `K(√d)` exactly when it is `(d) ∪ y` ([`TauCeti.galoisRes2_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/MuTwo/QuadraticCharacter.html#TauCeti.galoisRes2_eq_zero_iff)). It is the exact ambiguity that the restriction identity leaves in the Evens norm.
- **The Scharlau transfer on Witt rings** ([`TauCeti.WittRing.scharlauTransfer`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Transfer/Witt/Basic.html#TauCeti.WittRing.scharlauTransfer)) is `W(K)`-linear and compatible with base change. It is the map whose kernel and image the open milestone describes.

### Roadmap coverage

**Done:** Layers 0 to 8, every milestone the README lists. Work beyond the milestones changes no layer's state. It includes:

- the real-closed theory in Layers 4 and 5;
- `u = 4` over local fields in Layer 6;
- the full `ℚ₂` Hilbert-symbol table;
- the uniqueness of the Witt index and anisotropic part for degenerate forms in Layer 1;
- the Clifford invariants of two- and three-fold Pfister forms.

**Partial:** Layer 9. Three parts are proved:

- §9A: the transfer and its change of functional, including the uniqueness of the unit relating two functionals;
- §§9B–9C: the Galois setup with the kernel of restriction, the `Pin⁺` model and the value of the Evens norm;
- §9D: Kahn's formula in degrees one and two, with its dyadic acceptance example.

§9E, the exact sequence, is not proved.

## The frontier

- **The exact sequence of a quadratic extension**: for `L = K(√a)` and a functional `s` with `s(1) = 0`, the sequence `W(K) → W(K) → W(L) → W(K) → W(K)` must be shown exact at its three middle terms. The maps are multiplication by `⟨1, −a⟩`, base change, transfer, and multiplication by `⟨1, −a⟩` again. Three statements remain: `ker r = ⟨1, −a⟩·W(K)`, `ker s_* = r(W(K))` and `im s_* = ann⟨1, −a⟩`. The ingredients are in the tree: [`TauCeti.WittRing.baseChange`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/BaseChange.html#TauCeti.WittRing.baseChange), the transfer, [`TauCeti.oneFoldPfisterClass`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/FundamentalIdeal.html#TauCeti.oneFoldPfisterClass) and Witt cancellation. Over `ℚ₂`, the ideal and annihilator of `⟨1, 3⟩` are already explicit.
- **Dyadic Hilbert-symbol tables beyond `ℚ₂`**: `ℚ₂(√5)` now has explicit unit square classes and relative Stiefel-Whitney tables. No Hilbert-symbol table over it or over any other finite extension of `ℚ₂` was found in the tree. This lies beyond the milestones.
- **Handing off to the global theory**: `GlobalQuadraticForms` will use the local invariants, `u = 4` and the product formula for Hasse–Minkowski.
- **Graded cohomology**: the README excludes three items by design. They are the total Stiefel-Whitney class, the Evens norm in every degree, and Kahn's Théorème 2 for an arbitrary finite separable extension.
