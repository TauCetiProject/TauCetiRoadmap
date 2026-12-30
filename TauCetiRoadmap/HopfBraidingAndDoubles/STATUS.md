<!--tauceti-status:v1 {"roadmap":"HopfBraidingAndDoubles","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"the R-matrix braiding on modules with hexagons, triangularity, recovery of R (1.2), and the comodule-category and R-form comparisons of 1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b205293c6090522ecd47b081ca1d5e678e4cf301f1b815e8950060510745f654","roadmap":"HopfBraidingAndDoubles","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: HopfBraidingAndDoubles

This file documents the status of the HopfBraidingAndDoubles roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic theory of R-matrices (§1.1 without its categorical half) is in place, and the first comodule adapter for §1.3 has landed. Nothing yet connects R-matrices to braidings on representation categories. The Drinfeld-element, ribbon and Drinfeld-double layers have not begun.

### Named results

- **The Yang–Baxter equation** — every R-matrix of a bialgebra satisfies `R₁₂R₁₃R₂₃ = R₂₃R₁₃R₁₂` in `H ⊗ H ⊗ H`, with no finiteness assumption ([`TauCeti.RMatrix.yang_baxter`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/RMatrix.html#TauCeti.RMatrix.yang_baxter)).
- **The antipode formulas for an R-matrix** — over a Hopf algebra, `(S ⊗ id) R = R⁻¹`, `(id ⊗ S) R⁻¹ = R` and `(S ⊗ S) R = R` ([`TauCeti.RMatrix.antipode_rTensor_R`](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/RMatrix.html#TauCeti.RMatrix.antipode_rTensor_R), [`TauCeti.RMatrix.map_antipode_antipode_R`](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/RMatrix.html#TauCeti.RMatrix.map_antipode_antipode_R)).
- **The counit identities** — `(ε ⊗ id) R = (id ⊗ ε) R = 1`, and likewise for `R⁻¹` ([`TauCeti.RMatrix.projectRight_R`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/RMatrix.html#TauCeti.RMatrix.projectRight_R)).

### Notable definitions and infrastructure

- **R-matrices** — a unit `R` of `H ⊗ H` with `Δᵒᵖ(h) R = R Δ(h)`, `(Δ ⊗ id) R = R₁₃R₂₃` and `(id ⊗ Δ) R = R₁₃R₁₂`, following the README's convention ([`TauCeti.RMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/RMatrix.html#TauCeti.RMatrix)). The coproduct formulas for `R⁻¹` are proved too. This structure is what the braiding, the Drinfeld element and the double will all consume.
- **Transport and the trivial example** — R-matrices push forward along surjective bialgebra morphisms ([`TauCeti.RMatrix.map`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/RMatrix.html#TauCeti.RMatrix.map)), which covers transport along Hopf isomorphisms. `1` is an R-matrix for every cocommutative bialgebra ([`TauCeti.RMatrix.ofIsCocomm`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/RMatrix.html#TauCeti.RMatrix.ofIsCocomm)), which is the algebraic half of the group-algebra worked example.
- **The flipped coaction** — a comodule's coaction followed by the swap of tensor factors ([`TauCeti.Comodule.flipCoact`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/FlipCoact.html#TauCeti.Comodule.flipCoact)). Its coassociativity for the opposite coproduct, its counit identity and its naturality in comodule morphisms are proved. This is the raw material for §1.3's exchange of left and right comodules over the co-opposite coalgebra.

### Roadmap coverage

Layer 1 is partial. In §1.1 the definition, the counit identities, the inverse and antipode formulas, Yang–Baxter and transport are done. Still missing from §1.1 are the braiding on all left modules and on finite modules (naturality, hexagons, inverse, compatibility with the forgetful functor), the triangular/symmetric criterion and the reversed braiding from `(R₂₁)⁻¹`. The only braidings in the tree index on Hopf-module categories are the flip braidings for cocommutative bialgebras. §1.2 (recovering `R` from a braiding) has not begun. §1.3 has only the flipped-coaction identities: there is no bundled co-opposite comodule, no comparison of comodule categories, no R-form and no coquasitriangular braiding. Layers 2 and 3 are untouched: the tree index holds no Drinfeld element, no ribbon element and no Drinfeld double. Layer 0 is unassessed. Its supplier material exists, including finite Hopf modules with linear forgetful functors and the Hopf structure on the finite dual, but the roadmap's own exact, rigid and opposite-structure comparison refinements cannot be identified by name in the index.

## The frontier

- **The braiding on modules** — build `x ⊗ y ↦ Σ bᵢy ⊗ aᵢx` on all left modules from an R-matrix and prove naturality, both hexagons and the inverse formula. Then restrict it to finite modules through the existing finite Hopf-module category. All the algebraic identities it needs are in place.
- **The left/right comodule exchange** — bundle the flipped coaction as a comodule over the co-opposite coalgebra and prove that this gives an equivalence of comodule categories. Then add the matching flip of the R-form argument. The defining identities have already landed.
- **Triangularity** — define `R₂₁R = 1` and prove it equivalent to symmetry of the braiding on all modules, and on finite modules when `H` is finite-dimensional. This needs the braiding.
- **The Drinfeld element** — define `u = Σ S(bᵢ)aᵢ` and prove it is invertible and that `S²(h) = u h u⁻¹`. This needs only the algebraic API that has already landed, so it can proceed in parallel with the categorical work.
- **The coordinate Drinfeld double** — the algebra on `H ⊗ H*cop` with its Hopf structure and cross relation. It can draw on the existing finite-dual Hopf structure. The centre comparison has to wait for §1.2.
